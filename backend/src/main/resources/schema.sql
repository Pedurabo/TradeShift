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
