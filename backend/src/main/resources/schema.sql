CREATE TABLE IF NOT EXISTS organization_membership (
    user_id VARCHAR(120) NOT NULL,
    organization_id VARCHAR(120) NOT NULL,
    role VARCHAR(80) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (user_id, organization_id)
);

CREATE TABLE IF NOT EXISTS organization_record (
    id VARCHAR(120) NOT NULL,
    organization_id VARCHAR(120) NOT NULL,
    title VARCHAR(240) NOT NULL,
    classification VARCHAR(80) NOT NULL,
    PRIMARY KEY (id, organization_id)
);

CREATE INDEX IF NOT EXISTS idx_membership_user_org_active
    ON organization_membership (user_id, organization_id, active);

-- Isolated synthetic onboarding proof. No link to the public supplier catalogue.
CREATE TABLE IF NOT EXISTS proof_supplier_application (
    organization_id VARCHAR(120) PRIMARY KEY,
    display_name VARCHAR(120) NOT NULL,
    country_code VARCHAR(2) NOT NULL,
    supplier_type VARCHAR(40) NOT NULL CHECK (supplier_type IN ('MANUFACTURER', 'TRADING_COMPANY', 'WHOLESALER', 'DISTRIBUTOR', 'EXPORTER')),
    proposed_category VARCHAR(40) NOT NULL CHECK (proposed_category IN ('HOUSEHOLD_GENERAL_USE', 'PACKAGING_OFFICE_SUPPLIES')),
    status VARCHAR(30) NOT NULL CHECK (status IN ('DRAFT', 'SUBMITTED_PENDING')),
    version INTEGER NOT NULL CHECK (version > 0),
    updated_at VARCHAR(35) NOT NULL
);

CREATE TABLE IF NOT EXISTS proof_supplier_application_event (
    organization_id VARCHAR(120) NOT NULL REFERENCES proof_supplier_application(organization_id),
    application_version INTEGER NOT NULL CHECK (application_version > 0),
    actor_id VARCHAR(120) NOT NULL,
    event_type VARCHAR(40) NOT NULL CHECK (event_type IN ('DRAFT_SAVED', 'SYNTHETIC_SUBMITTED')),
    occurred_at VARCHAR(35) NOT NULL,
    PRIMARY KEY (organization_id, application_version)
);

-- Private synthetic preparation records, not approved listings. Access is
-- independently gated by current owner membership and the synthetic application.
CREATE TABLE IF NOT EXISTS proof_product_draft (
    organization_id VARCHAR(120) NOT NULL,
    draft_id VARCHAR(36) NOT NULL,
    name VARCHAR(120) NOT NULL,
    category VARCHAR(40) NOT NULL CHECK (category IN ('HOUSEHOLD_GENERAL_USE', 'PACKAGING_OFFICE_SUPPLIES')),
    description VARCHAR(1000) NOT NULL,
    origin_country VARCHAR(2) NOT NULL,
    minimum_order_quantity INTEGER NOT NULL CHECK (minimum_order_quantity BETWEEN 1 AND 1000000),
    unit VARCHAR(10) NOT NULL CHECK (unit IN ('UNIT', 'PACK', 'BOX', 'CARTON')),
    lead_time_days INTEGER NOT NULL CHECK (lead_time_days BETWEEN 0 AND 365),
    indicative_price VARCHAR(12) NOT NULL,
    currency VARCHAR(3) NOT NULL CHECK (currency IN ('', 'USD', 'CNY', 'UGX')),
    status VARCHAR(12) NOT NULL CHECK (status IN ('DRAFT', 'ARCHIVED')),
    version INTEGER NOT NULL CHECK (version > 0),
    updated_at VARCHAR(35) NOT NULL,
    PRIMARY KEY (organization_id, draft_id),
    CHECK ((indicative_price = '' AND currency = '') OR (indicative_price <> '' AND currency <> ''))
);

CREATE TABLE IF NOT EXISTS proof_product_draft_event (
    organization_id VARCHAR(120) NOT NULL,
    draft_id VARCHAR(36) NOT NULL,
    draft_version INTEGER NOT NULL CHECK (draft_version > 0),
    actor_id VARCHAR(120) NOT NULL,
    event_type VARCHAR(40) NOT NULL CHECK (event_type IN ('DRAFT_SAVED', 'DRAFT_ARCHIVED')),
    occurred_at VARCHAR(35) NOT NULL,
    PRIMARY KEY (organization_id, draft_id, draft_version),
    FOREIGN KEY (organization_id, draft_id) REFERENCES proof_product_draft(organization_id, draft_id)
);

-- Explicit synthetic RFQ fixture allowlist. No API grants fixture eligibility.
-- This is not supplier approval or a public supplier listing.
CREATE TABLE IF NOT EXISTS proof_rfq_fixture_supplier (
    supplier_org VARCHAR(120) NOT NULL,
    category VARCHAR(40) NOT NULL CHECK (category IN ('HOUSEHOLD_GENERAL_USE', 'PACKAGING_OFFICE_SUPPLIES')),
    active BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (supplier_org, category)
);

CREATE TABLE IF NOT EXISTS proof_rfq (
    buyer_org VARCHAR(120) NOT NULL,
    rfq_id VARCHAR(36) NOT NULL,
    title VARCHAR(120) NOT NULL,
    category VARCHAR(40) NOT NULL CHECK (category IN ('HOUSEHOLD_GENERAL_USE', 'PACKAGING_OFFICE_SUPPLIES')),
    specification VARCHAR(1000) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity BETWEEN 1 AND 1000000),
    unit VARCHAR(10) NOT NULL CHECK (unit IN ('UNIT', 'PACK', 'BOX', 'CARTON')),
    deadline VARCHAR(35) NOT NULL,
    status VARCHAR(12) NOT NULL CHECK (status IN ('DRAFT', 'ISSUED')),
    version INTEGER NOT NULL CHECK (version > 0),
    PRIMARY KEY (buyer_org, rfq_id),
    UNIQUE (buyer_org, rfq_id, version)
);

CREATE TABLE IF NOT EXISTS proof_rfq_invitation (
    buyer_org VARCHAR(120) NOT NULL,
    rfq_id VARCHAR(36) NOT NULL,
    supplier_org VARCHAR(120) NOT NULL,
    rfq_version INTEGER NOT NULL CHECK (rfq_version > 0),
    PRIMARY KEY (buyer_org, rfq_id, supplier_org),
    UNIQUE (buyer_org, rfq_id, supplier_org, rfq_version),
    FOREIGN KEY (buyer_org, rfq_id, rfq_version) REFERENCES proof_rfq(buyer_org, rfq_id, version),
    CHECK (buyer_org <> supplier_org)
);

CREATE TABLE IF NOT EXISTS proof_rfq_quote (
    buyer_org VARCHAR(120) NOT NULL,
    rfq_id VARCHAR(36) NOT NULL,
    supplier_org VARCHAR(120) NOT NULL,
    rfq_version INTEGER NOT NULL CHECK (rfq_version > 0),
    quote_version INTEGER NOT NULL CHECK (quote_version BETWEEN 1 AND 20),
    currency VARCHAR(3) NOT NULL CHECK (currency IN ('USD', 'CNY', 'UGX')),
    unit_price VARCHAR(12) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity BETWEEN 1 AND 1000000),
    unit VARCHAR(10) NOT NULL CHECK (unit IN ('UNIT', 'PACK', 'BOX', 'CARTON')),
    lead_time_days INTEGER NOT NULL CHECK (lead_time_days BETWEEN 0 AND 365),
    validity_until VARCHAR(35) NOT NULL,
    terms VARCHAR(1000) NOT NULL,
    submitted_at VARCHAR(35) NOT NULL,
    PRIMARY KEY (buyer_org, rfq_id, supplier_org, quote_version),
    FOREIGN KEY (buyer_org, rfq_id, supplier_org, rfq_version) REFERENCES proof_rfq_invitation(buyer_org, rfq_id, supplier_org, rfq_version)
);

CREATE TABLE IF NOT EXISTS proof_rfq_event (
    event_id VARCHAR(36) PRIMARY KEY,
    buyer_org VARCHAR(120) NOT NULL,
    rfq_id VARCHAR(36) NOT NULL,
    rfq_version INTEGER NOT NULL CHECK (rfq_version > 0),
    supplier_org VARCHAR(120),
    quote_version INTEGER,
    actor_id VARCHAR(120) NOT NULL,
    event_type VARCHAR(40) NOT NULL CHECK (event_type IN ('DRAFT_SAVED', 'SYNTHETIC_ISSUED', 'SYNTHETIC_QUOTED')),
    occurred_at VARCHAR(35) NOT NULL,
    FOREIGN KEY (buyer_org, rfq_id) REFERENCES proof_rfq(buyer_org, rfq_id)
);


-- Invitation-scoped append-only synthetic clarification history. The private
-- actor identity is retained for audit but never projected into responses.
CREATE TABLE IF NOT EXISTS proof_rfq_message (
    buyer_org VARCHAR(120) NOT NULL,
    rfq_id VARCHAR(36) NOT NULL,
    supplier_org VARCHAR(120) NOT NULL,
    rfq_version INTEGER NOT NULL CHECK (rfq_version > 0),
    message_id VARCHAR(36) NOT NULL,
    sequence_number INTEGER NOT NULL CHECK (sequence_number BETWEEN 1 AND 50),
    sender_org VARCHAR(120) NOT NULL,
    actor_id VARCHAR(120) NOT NULL,
    message_body VARCHAR(1000) NOT NULL,
    sent_at VARCHAR(35) NOT NULL,
    PRIMARY KEY (buyer_org, rfq_id, supplier_org, message_id),
    UNIQUE (buyer_org, rfq_id, supplier_org, sequence_number),
    FOREIGN KEY (buyer_org, rfq_id, supplier_org, rfq_version) REFERENCES proof_rfq_invitation(buyer_org, rfq_id, supplier_org, rfq_version),
    CHECK (sender_org = buyer_org OR sender_org = supplier_org)
);
