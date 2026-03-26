-- Create privileges table with per-action RecordScope/TimeScope columns
CREATE TABLE IF NOT EXISTS privileges
(
    id                   UUID            NOT NULL DEFAULT gen_random_uuid(),
    module_document_id   UUID,
    role_id              UUID,

    -- per-action scopes
    view_record_scope    VARCHAR(32)     NOT NULL,
    view_time_scope      VARCHAR(32)     NOT NULL,
    create_record_scope  VARCHAR(32)     NOT NULL,
    create_time_scope    VARCHAR(32)     NOT NULL,
    update_record_scope  VARCHAR(32)     NOT NULL,
    update_time_scope    VARCHAR(32)     NOT NULL,
    delete_record_scope  VARCHAR(32)     NOT NULL,
    delete_time_scope    VARCHAR(32)     NOT NULL,

    CONSTRAINT pk_privileges PRIMARY KEY (id)
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_privileges_module_document ON privileges (module_document_id);
CREATE INDEX IF NOT EXISTS idx_privileges_role ON privileges (role_id);
