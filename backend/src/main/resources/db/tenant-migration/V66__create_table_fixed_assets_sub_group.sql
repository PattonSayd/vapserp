CREATE TABLE fixed_assets_sub_group
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    fsg_main_group_id  UUID                        NOT NULL,
    fsg_name           VARCHAR(50)                 NOT NULL,
    CONSTRAINT pk_fixed_assets_sub_group PRIMARY KEY (id)
);

ALTER TABLE fixed_assets_sub_group
    ADD CONSTRAINT FK_FIXED_ASSETS_SUB_GROUP_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE fixed_assets_sub_group
    ADD CONSTRAINT FK_FIXED_ASSETS_SUB_GROUP_ON_FSG_MAIN_GROUP FOREIGN KEY (fsg_main_group_id) REFERENCES fixed_assets_main_groups (id);

ALTER TABLE fixed_assets_sub_group
    ADD CONSTRAINT FK_FIXED_ASSETS_SUB_GROUP_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);