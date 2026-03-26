-- App Settings Table for tenant-specific application configuration
CREATE TABLE app_settings
(
    id                  UUID         NOT NULL DEFAULT gen_random_uuid(),
    default_currency_id UUID,
    decimal_places      INTEGER      NOT NULL DEFAULT 2,
    tax                 DECIMAL      not null DEFAULT 18.0,
    costing_method      INTEGER      not null DEFAULT 0,
    industry            VARCHAR(255) NOT NULL DEFAULT '',
    date_format         VARCHAR(15)  not null default 'dd.MM.yyyy',
    country             VARCHAR(50),
    city                VARCHAR(50),
    region              VARCHAR(50),
    address             VARCHAR(255),
    brand_color         VARCHAR(255),
    deleted             BOOLEAN      NOT NULL DEFAULT FALSE,
    deleted_by          UUID,
    created_by          UUID,
    created_date        TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date  TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_by         UUID
);

CREATE INDEX idx_app_settings_currency ON app_settings (default_currency_id);
CREATE INDEX idx_app_settings_created_by ON app_settings (created_by);
CREATE INDEX idx_app_settings_modified_by ON app_settings (modified_by);

INSERT INTO app_settings (default_currency_id, decimal_places, tax, costing_method, industry, date_format, country,
                          city, region,
                          address,
                          brand_color, deleted, created_date,
                          last_modified_date)
SELECT id,
       2,
       18,
       0,
       '',
       'dd.MM.yyyy',
       null,
       null,
       null,
       null,
       null,
       false,
       CURRENT_TIMESTAMP,
       CURRENT_TIMESTAMP
FROM currencies
WHERE code = 'AZN'
LIMIT 1;
