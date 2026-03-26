CREATE TABLE serial_number_movements
(
    id                     UUID       NOT NULL,
    stock_movement_line_id UUID       NOT NULL,
    serial_number_id       UUID       NOT NULL,
    from_warehouse_id      UUID,
    to_warehouse_id        UUID,
    stock_id               UUID       NOT NULL,
    quantity               DECIMAL    NOT NULL,
    type                   VARCHAR(3) NOT NULL,
    CONSTRAINT pk_serial_number_movements PRIMARY KEY (id)
);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT FK_SERIAL_NUMBER_MOVEMENTS_ON_FROM_WAREHOUSE FOREIGN KEY (from_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT FK_SERIAL_NUMBER_MOVEMENTS_ON_SERIAL_NUMBER FOREIGN KEY (serial_number_id) REFERENCES serial_numbers (id);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT FK_SERIAL_NUMBER_MOVEMENTS_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT FK_SERIAL_NUMBER_MOVEMENTS_ON_STOCK_MOVEMENT_LINE FOREIGN KEY (stock_movement_line_id) REFERENCES stock_movement_lines (id);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT FK_SERIAL_NUMBER_MOVEMENTS_ON_TO_WAREHOUSE FOREIGN KEY (to_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE serial_number_movements
    ADD CONSTRAINT quantity_always_one CHECK (quantity = 1);