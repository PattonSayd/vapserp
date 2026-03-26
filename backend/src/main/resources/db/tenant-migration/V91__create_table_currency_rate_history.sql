CREATE TABLE currency_rate_history
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    currency_id        UUID                        NOT NULL,
    rate               DECIMAL(19, 6)              NOT NULL,
    date               TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    CONSTRAINT pk_currency_rate_history PRIMARY KEY (id)
);

CREATE INDEX idx_currency_rate_date ON currency_rate_history (date);

ALTER TABLE currency_rate_history
    ADD CONSTRAINT FK_CURRENCY_RATE_HISTORY_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE currency_rate_history
    ADD CONSTRAINT FK_CURRENCY_RATE_HISTORY_ON_CURRENCY FOREIGN KEY (currency_id) REFERENCES currencies (id);

CREATE INDEX idx_currency_rate_currency_id ON currency_rate_history (currency_id);

ALTER TABLE currency_rate_history
    ADD CONSTRAINT FK_CURRENCY_RATE_HISTORY_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);