CREATE TABLE IF NOT EXISTS field_permission (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    doc_name VARCHAR(50),
    field_name VARCHAR(100) NOT NULL,
    view BOOLEAN NOT NULL DEFAULT FALSE,
    edit BOOLEAN NOT NULL DEFAULT FALSE,
    role_id UUID,

    -- Unique constraint for doc_name + field_name combination
    CONSTRAINT field_permission_doc_field_unique UNIQUE (doc_name, field_name)
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_field_permission_doc_name ON field_permission (doc_name);
CREATE INDEX IF NOT EXISTS idx_field_permission_field_name ON field_permission (field_name);
