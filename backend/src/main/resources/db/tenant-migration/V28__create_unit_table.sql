CREATE TABLE units
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    code               VARCHAR(50)                 NOT NULL,
    unit_type          INTEGER DEFAULT 1           NOT NULL,
    deleted_by UUID,
    CONSTRAINT pk_units PRIMARY KEY (id)
);

CREATE INDEX idx_units_code ON units (code);

ALTER TABLE units
    ADD CONSTRAINT FK_UNITS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE units
    ADD CONSTRAINT FK_UNITS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);