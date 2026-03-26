CREATE TABLE taxes
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(255),
    tax_value          DOUBLE PRECISION,
    tax_type           INT,
    CONSTRAINT pk_taxes PRIMARY KEY (id)
);

ALTER TABLE taxes
    ADD CONSTRAINT FK_TAXES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE taxes
    ADD CONSTRAINT FK_TAXES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);
