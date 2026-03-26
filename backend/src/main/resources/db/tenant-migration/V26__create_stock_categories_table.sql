CREATE TABLE stock_categories
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(200)                NOT NULL,
    deleted_by UUID,
    CONSTRAINT pk_stock_categories PRIMARY KEY (id)
);

ALTER TABLE stock_categories
    ADD CONSTRAINT uc_stock_categories_name UNIQUE (name);

CREATE INDEX idx_category_name ON stock_categories (name);

ALTER TABLE stock_categories
    ADD CONSTRAINT FK_STOCK_CATEGORIES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_categories
    ADD CONSTRAINT FK_STOCK_CATEGORIES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);
