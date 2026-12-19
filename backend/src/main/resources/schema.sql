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
