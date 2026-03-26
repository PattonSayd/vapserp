CREATE TABLE shelves
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(200)                NOT NULL,
    description        VARCHAR(300),
    CONSTRAINT pk_shelves PRIMARY KEY (id)
);

ALTER TABLE shelves
    ADD CONSTRAINT uc_shelves_name UNIQUE (name);

CREATE INDEX idx_stock_shelf_name ON shelves (name);

ALTER TABLE shelves
    ADD CONSTRAINT FK_SHELVES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE shelves
    ADD CONSTRAINT FK_SHELVES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);