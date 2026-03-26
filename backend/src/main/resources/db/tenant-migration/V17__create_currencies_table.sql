CREATE TABLE currencies
(
    id                    UUID PRIMARY KEY            NOT NULL DEFAULT gen_random_uuid(),
    deleted               BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by            UUID,
    modified_by           UUID,
    created_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date    TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    code                  VARCHAR(3)                  NOT NULL,
    name                  VARCHAR(100)                NOT NULL,
    symbol                VARCHAR(10),
    deleted_by UUID,
    exchange_rate_to_base DECIMAL                     NOT NULL
);

ALTER TABLE currencies
    ADD CONSTRAINT uc_currencies_code UNIQUE (code);

CREATE INDEX idx_currency_code ON currencies (code);

CREATE INDEX idx_currency_name ON currencies (name);

ALTER TABLE currencies
    ADD CONSTRAINT FK_CURRENCIES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

-- Insert default AZN currency for each tenant TODO in the future, this behaviour can be changed for better Onboarding
INSERT INTO currencies (code, name, symbol, exchange_rate_to_base, deleted, created_date, last_modified_date)
VALUES ('AZN', 'Azerbaijani Manat', '₼', 1.0, false, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);