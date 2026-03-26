CREATE TABLE delivery_types
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    dty_name           VARCHAR(100)                NOT NULL,
    dty_description    VARCHAR(200),
    CONSTRAINT pk_delivery_types PRIMARY KEY (id)
);

ALTER TABLE delivery_types
    ADD CONSTRAINT uc_delivery_types_dty_name UNIQUE (dty_name);

CREATE INDEX idx_dty_name ON delivery_types (dty_name);

ALTER TABLE delivery_types
    ADD CONSTRAINT FK_DELIVERY_TYPES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE delivery_types
    ADD CONSTRAINT FK_DELIVERY_TYPES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);