CREATE TABLE stock_warehouses
(
    id                     UUID                        NOT NULL,
    deleted                BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by             UUID,
    created_by             UUID,
    created_date           TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date     TIMESTAMP WITHOUT TIME ZONE,
    modified_by            UUID,
    stock_id               UUID                        NOT NULL,
    warehouse_id           UUID,
    min_level              BIGINT,
    max_level              BIGINT,
    available_for_order    BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_sale     BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_purchase BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_return   BOOLEAN DEFAULT TRUE        NOT NULL,
    CONSTRAINT pk_stock_warehouses PRIMARY KEY (id)
);

ALTER TABLE stock_warehouses
    ADD CONSTRAINT FK_STOCK_WAREHOUSES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_warehouses
    ADD CONSTRAINT FK_STOCK_WAREHOUSES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_warehouses
    ADD CONSTRAINT FK_STOCK_WAREHOUSES_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE stock_warehouses
    ADD CONSTRAINT FK_STOCK_WAREHOUSES_ON_WAREHOUSE FOREIGN KEY (warehouse_id) REFERENCES warehouses (id);