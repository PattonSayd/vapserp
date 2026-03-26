CREATE TABLE size_movements
(
    id                     UUID     NOT NULL,
    stock_movement_line_id UUID,
    size_id                UUID,
    from_warehouse_id      UUID,
    to_warehouse_id        UUID,
    stock_id               UUID,
    quantity               DECIMAL,
    type                   SMALLINT NOT NULL,
    CONSTRAINT pk_size_movements PRIMARY KEY (id)
);

ALTER TABLE size_movements
    ADD CONSTRAINT FK_SIZE_MOVEMENTS_ON_FROM_WAREHOUSE FOREIGN KEY (from_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE size_movements
    ADD CONSTRAINT FK_SIZE_MOVEMENTS_ON_SIZE FOREIGN KEY (size_id) REFERENCES sizes (id);

ALTER TABLE size_movements
    ADD CONSTRAINT FK_SIZE_MOVEMENTS_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE size_movements
    ADD CONSTRAINT FK_SIZE_MOVEMENTS_ON_STOCK_MOVEMENT_LINE FOREIGN KEY (stock_movement_line_id) REFERENCES stock_movement_lines (id);

ALTER TABLE size_movements
    ADD CONSTRAINT FK_SIZE_MOVEMENTS_ON_TO_WAREHOUSE FOREIGN KEY (to_warehouse_id) REFERENCES warehouses (id);