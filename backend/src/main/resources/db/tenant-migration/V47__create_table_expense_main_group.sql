CREATE TABLE expense_main_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    exp_mg_name        VARCHAR(255)                NOT NULL,
    CONSTRAINT pk_expense_main_groups PRIMARY KEY (id)
);

ALTER TABLE expense_main_groups
    ADD CONSTRAINT uc_expense_main_groups_exp_mg_name UNIQUE (exp_mg_name);

CREATE INDEX idx_expense_main_group_name ON expense_main_groups (exp_mg_name);

ALTER TABLE expense_main_groups
    ADD CONSTRAINT FK_EXPENSE_MAIN_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE expense_main_groups
    ADD CONSTRAINT FK_EXPENSE_MAIN_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);