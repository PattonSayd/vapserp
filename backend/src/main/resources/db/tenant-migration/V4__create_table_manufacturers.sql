CREATE TABLE stock_manufacturers
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    name               VARCHAR(100)                NOT NULL,
    modified_by        UUID NOT NULL ,
    deleted_by UUID,
    CONSTRAINT pk_stock_manufacturers PRIMARY KEY (id)
);

CREATE INDEX name ON stock_manufacturers (name);

ALTER TABLE stock_manufacturers
    ADD CONSTRAINT FK_STOCK_MANUFACTURERS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_manufacturers
    ADD CONSTRAINT FK_STOCK_MANUFACTURERS_ON_UPDATE_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_manufacturers
    ADD CONSTRAINT FK_STOCK_MANUFACTURERS_ON_DELETE_BY FOREIGN KEY (deleted_by) REFERENCES users (id);