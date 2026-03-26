CREATE TABLE IF NOT EXISTS super_admins (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    full_name VARCHAR(100),
    active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Index to speed up lookups
CREATE INDEX IF NOT EXISTS idx_super_admins_username ON super_admins (username);
CREATE INDEX IF NOT EXISTS idx_super_admins_active ON super_admins (active);