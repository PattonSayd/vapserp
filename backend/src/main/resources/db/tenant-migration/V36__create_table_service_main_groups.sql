CREATE TABLE service_main_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(100)                NOT NULL,
    CONSTRAINT pk_service_main_groups PRIMARY KEY (id)
);

CREATE INDEX idx_service_main_group_name ON service_main_groups (name);

ALTER TABLE service_main_groups
    ADD CONSTRAINT FK_SERVICE_MAIN_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE service_main_groups
    ADD CONSTRAINT FK_SERVICE_MAIN_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);