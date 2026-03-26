CREATE TABLE stock_price_history
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    stock_price_id     UUID,
    old_price          DECIMAL                     NOT NULL,
    new_price          DECIMAL                     NOT NULL,
    changed_date       TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_stock_price_history PRIMARY KEY (id)
);

ALTER TABLE stock_price_history
    ADD CONSTRAINT FK_STOCK_PRICE_HISTORY_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_price_history
    ADD CONSTRAINT FK_STOCK_PRICE_HISTORY_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_price_history
    ADD CONSTRAINT FK_STOCK_PRICE_HISTORY_ON_STOCK_PRICE FOREIGN KEY (stock_price_id) REFERENCES stock_prices (id);