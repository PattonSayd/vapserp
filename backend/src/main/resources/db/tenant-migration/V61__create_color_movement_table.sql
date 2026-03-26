CREATE TABLE color_movements
(
    id                     UUID     NOT NULL,
    stock_movement_line_id UUID,
    color_id               UUID,
    from_warehouse_id      UUID,
    to_warehouse_id        UUID,
    stock_id               UUID,
    quantity               DOUBLE PRECISION,
    type                   SMALLINT NOT NULL,
    CONSTRAINT pk_color_movements PRIMARY KEY (id)
);

ALTER TABLE color_movements
    ADD CONSTRAINT FK_COLOR_MOVEMENTS_ON_COLOR FOREIGN KEY (color_id) REFERENCES colors (id);

ALTER TABLE color_movements
    ADD CONSTRAINT FK_COLOR_MOVEMENTS_ON_FROM_WAREHOUSE FOREIGN KEY (from_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE color_movements
    ADD CONSTRAINT FK_COLOR_MOVEMENTS_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE color_movements
    ADD CONSTRAINT FK_COLOR_MOVEMENTS_ON_STOCK_MOVEMENT_LINE FOREIGN KEY (stock_movement_line_id) REFERENCES stock_movement_lines (id);

ALTER TABLE color_movements
    ADD CONSTRAINT FK_COLOR_MOVEMENTS_ON_TO_WAREHOUSE FOREIGN KEY (to_warehouse_id) REFERENCES warehouses (id);