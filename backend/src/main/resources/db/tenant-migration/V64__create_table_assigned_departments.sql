CREATE TABLE assigned_departments
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    asd_code           VARCHAR(50)                 NOT NULL,
    asd_name           VARCHAR(100)                NOT NULL,
    CONSTRAINT pk_assigned_departments PRIMARY KEY (id)
);

ALTER TABLE assigned_departments
    ADD CONSTRAINT uc_assigned_departments_asd_code UNIQUE (asd_code);

ALTER TABLE assigned_departments
    ADD CONSTRAINT FK_ASSIGNED_DEPARTMENTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE assigned_departments
    ADD CONSTRAINT FK_ASSIGNED_DEPARTMENTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);