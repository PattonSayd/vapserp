CREATE TABLE stock_brands
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    name               VARCHAR(50)                 NOT NULL,
    modified_by        UUID,
    deleted_by UUID,
    CONSTRAINT pk_stock_brands PRIMARY KEY (id)
);

ALTER TABLE stock_brands
    ADD CONSTRAINT uc_stock_brands_name UNIQUE (name);

CREATE INDEX idx_stock_brand_name ON stock_brands (name);

ALTER TABLE stock_brands
    ADD CONSTRAINT FK_STOCK_BRANDS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

--STOCK BRANDS
ALTER TABLE stock_brands
    ADD CONSTRAINT FK_STOCK_BRANDS_ON_UPDATED_BY FOREIGN KEY (modified_by) REFERENCES users (id);



