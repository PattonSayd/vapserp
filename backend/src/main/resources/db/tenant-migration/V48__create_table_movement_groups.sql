CREATE TABLE movement_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    mvg_name           VARCHAR(255)                NOT NULL,
    CONSTRAINT pk_movement_groups PRIMARY KEY (id)
);

ALTER TABLE movement_groups
    ADD CONSTRAINT FK_MOVEMENT_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE movement_groups
    ADD CONSTRAINT FK_MOVEMENT_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);