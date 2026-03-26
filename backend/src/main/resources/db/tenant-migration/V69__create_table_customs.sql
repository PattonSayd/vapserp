CREATE TABLE customs
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    ctm_name           VARCHAR(100)                NOT NULL,
    CONSTRAINT pk_customs PRIMARY KEY (id)
);

ALTER TABLE customs
    ADD CONSTRAINT FK_CUSTOMS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE customs
    ADD CONSTRAINT FK_CUSTOMS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);