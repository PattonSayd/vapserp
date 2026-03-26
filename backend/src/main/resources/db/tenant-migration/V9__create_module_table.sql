CREATE TABLE IF NOT EXISTS modules
(
    id           UUID PRIMARY KEY      DEFAULT gen_random_uuid(),
    parent_id    UUID,
    name         VARCHAR(100) NOT NULL,
    display_name VARCHAR(100),
    url          VARCHAR(255),
    icon         VARCHAR(100),
    type         VARCHAR(50),
    order_number INTEGER      NOT NULL DEFAULT 0,
    -- Foreign key constraint for parent module (within tenant schema)
    CONSTRAINT fk_modules_parent FOREIGN KEY (parent_id) REFERENCES modules (id) ON DELETE CASCADE
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_modules_parent_id ON modules (parent_id);
CREATE INDEX IF NOT EXISTS idx_modules_name ON modules (name);