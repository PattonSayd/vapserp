CREATE TABLE stock_units
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    stock_id           UUID,
    unit_id            UUID,
    capacity           DECIMAL(19, 4) DEFAULT 0,
    gross_weight       DECIMAL(19, 4) DEFAULT 0,
    net_weight         DECIMAL(19, 4) DEFAULT 0,
    coefficient        DECIMAL(19, 4) DEFAULT 1,
    main_unit          BOOLEAN        DEFAULT FALSE,
    deleted_by UUID,
    CONSTRAINT pk_stock_units PRIMARY KEY (id)
);

ALTER TABLE stock_units
    ADD CONSTRAINT FK_STOCK_UNITS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_units
    ADD CONSTRAINT FK_STOCK_UNITS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_units
    ADD CONSTRAINT FK_STOCK_UNITS_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);

ALTER TABLE stock_units
    ADD CONSTRAINT FK_STOCK_UNITS_ON_UNIT FOREIGN KEY (unit_id) REFERENCES units (id);