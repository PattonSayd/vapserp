-- Create table to store documents under modules
CREATE TABLE IF NOT EXISTS module_documents
(
    id                 UUID            NOT NULL DEFAULT gen_random_uuid(),
    module_id          UUID            NOT NULL,
    order_number       INTEGER         NOT NULL,
    name               VARCHAR(100)    NOT NULL,
    display_name       VARCHAR(100)    NOT NULL,
    url                VARCHAR(200)    NOT NULL,
    icon               TEXT            NOT NULL,
    type               VARCHAR(100)    NOT NULL,
    deleted            BOOLEAN         NOT NULL DEFAULT FALSE,
    created_by         UUID,
    created_date       TIMESTAMPTZ     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMPTZ     DEFAULT CURRENT_TIMESTAMP,
    version            BIGINT          NOT NULL DEFAULT 0,
    CONSTRAINT pk_module_documents PRIMARY KEY (id)
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_module_documents_module ON module_documents (module_id);
CREATE UNIQUE INDEX IF NOT EXISTS uc_module_documents_module_name ON module_documents (module_id, name);
