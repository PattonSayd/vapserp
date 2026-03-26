CREATE TABLE stocks_main_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(100)                NOT NULL,
    CONSTRAINT pk_stocks_main_groups PRIMARY KEY (id)
);

ALTER TABLE stocks_main_groups
    ADD CONSTRAINT uc_stocks_main_groups_name UNIQUE (name);

CREATE INDEX idx_main_group_name ON stocks_main_groups (name);

ALTER TABLE stocks_main_groups
    ADD CONSTRAINT FK_STOCKS_MAIN_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stocks_main_groups
    ADD CONSTRAINT FK_STOCKS_MAIN_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);