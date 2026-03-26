-- Remove the enum type creation for better CI compatibility
-- CREATE TYPE area_type AS ENUM ('REGION','COUNTRY', 'CITY', 'DISTRICT', 'NEIGHBORHOOD');

CREATE TABLE IF NOT EXISTS areas
(
    id                 UUID PRIMARY KEY      DEFAULT gen_random_uuid(),
    code               VARCHAR(50)  NOT NULL UNIQUE,
    name               VARCHAR(100) NOT NULL,
    parent_id          UUID,
    description        TEXT,
    type               INT          NOT NULL CHECK (type IN (0, 1, 2, 3, 4)),
    deleted            BOOLEAN      NOT NULL DEFAULT FALSE,
    created_by         UUID,
    created_date       TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_by        UUID,
    last_modified_date TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    version            BIGINT       NOT NULL DEFAULT 0,
    deleted_by         UUID,

    -- Foreign key constraint for parent area (within tenant schema)
    CONSTRAINT fk_areas_parent FOREIGN KEY (parent_id) REFERENCES areas (id) ON DELETE CASCADE
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_areas_code ON areas (code);
CREATE INDEX IF NOT EXISTS idx_areas_parent_id ON areas (parent_id);
CREATE INDEX IF NOT EXISTS idx_areas_type ON areas (type);
CREATE INDEX IF NOT EXISTS idx_areas_created_by ON areas (created_by);