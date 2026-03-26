CREATE TABLE fixed_assets_main_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    fmg_name           VARCHAR(50)                 NOT NULL,
    CONSTRAINT pk_fixed_assets_main_groups PRIMARY KEY (id)
);

ALTER TABLE fixed_assets_main_groups
    ADD CONSTRAINT FK_FIXED_ASSETS_MAIN_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE fixed_assets_main_groups
    ADD CONSTRAINT FK_FIXED_ASSETS_MAIN_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);