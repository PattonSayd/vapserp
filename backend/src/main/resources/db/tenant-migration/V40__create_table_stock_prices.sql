CREATE TABLE stock_prices
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    stock_id           UUID,
    price_type_id      UUID,
    unit_id            UUID,
    currency_id        UUID,
    price              DECIMAL                     NOT NULL,
    CONSTRAINT pk_stock_prices PRIMARY KEY (id)
);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_CURRENCY FOREIGN KEY (currency_id) REFERENCES currencies (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_PRICE_TYPE FOREIGN KEY (price_type_id) REFERENCES price_types (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT FK_STOCK_PRICES_ON_UNIT FOREIGN KEY (unit_id) REFERENCES units (id);

ALTER TABLE stock_prices
    ADD CONSTRAINT uk_stock_price_type_unit_currency UNIQUE (stock_id, price_type_id, unit_id, currency_id);