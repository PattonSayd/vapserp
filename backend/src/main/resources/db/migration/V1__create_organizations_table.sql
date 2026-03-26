CREATE TABLE IF NOT EXISTS organizations
(
    id                 UUID PRIMARY KEY     DEFAULT gen_random_uuid(),
    name               VARCHAR(50) NOT NULL UNIQUE,
    schema_name        VARCHAR(50) NOT NULL UNIQUE,
    tax_number         VARCHAR(20),
    address            VARCHAR(500),
    sector             VARCHAR(100),
    description        VARCHAR(255),
    contact_email      VARCHAR(100),
    contact_phone      VARCHAR(50),
    otp_code           VARCHAR(6),
    active             BOOLEAN     NOT NULL DEFAULT TRUE,
    verified           BOOLEAN     NOT NULL DEFAULT false,
    deleted            BOOLEAN     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    created_date       TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    version            BIGINT      NOT NULL DEFAULT 0
);

-- Index to speed up lookups
CREATE INDEX IF NOT EXISTS idx_organizations_name ON organizations (name);
CREATE INDEX IF NOT EXISTS idx_organizations_schema_name ON organizations (schema_name);
CREATE INDEX IF NOT EXISTS idx_organizations_active ON organizations (active);
CREATE INDEX IF NOT EXISTS idx_organizations_created_by ON organizations (created_by);