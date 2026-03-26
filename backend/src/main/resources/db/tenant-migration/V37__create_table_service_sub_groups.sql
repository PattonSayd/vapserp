CREATE TABLE service_sub_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    main_group_id      UUID                        NOT NULL,
    name               VARCHAR(100)                NOT NULL,
    CONSTRAINT pk_service_sub_groups PRIMARY KEY (id)
);

ALTER TABLE service_sub_groups
    ADD CONSTRAINT FK_SERVICE_SUB_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE service_sub_groups
    ADD CONSTRAINT FK_SERVICE_SUB_GROUPS_ON_MAIN_GROUP FOREIGN KEY (main_group_id) REFERENCES service_main_groups (id);

ALTER TABLE service_sub_groups
    ADD CONSTRAINT FK_SERVICE_SUB_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);