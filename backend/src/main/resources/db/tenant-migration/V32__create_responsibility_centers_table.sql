CREATE TABLE responsibility_centers
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(255)                NOT NULL,
    deleted_by UUID,
    CONSTRAINT pk_responsibility_centers PRIMARY KEY (id)
);

CREATE INDEX idx_responsibility_name ON responsibility_centers (name);

ALTER TABLE responsibility_centers
    ADD CONSTRAINT FK_RESPONSIBILITY_CENTERS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE responsibility_centers
    ADD CONSTRAINT FK_RESPONSIBILITY_CENTERS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);