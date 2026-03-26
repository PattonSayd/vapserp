CREATE TABLE stock_barcodes
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    stock_id           UUID                        NOT NULL,
    barcode            VARCHAR(100)                NOT NULL,
    type               INTEGER DEFAULT 0           NOT NULL,
    unit_id            UUID,
    size_id            UUID,
    color_id           UUID,
    CONSTRAINT pk_stock_barcodes PRIMARY KEY (id)
);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT uc_stock_barcodes_barcode UNIQUE (barcode);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_COLOR FOREIGN KEY (color_id) REFERENCES colors (id);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_SIZE FOREIGN KEY (size_id) REFERENCES sizes (id);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE stock_barcodes
    ADD CONSTRAINT FK_STOCK_BARCODES_ON_UNIT FOREIGN KEY (unit_id) REFERENCES units (id);