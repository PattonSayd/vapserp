CREATE TABLE expense_sub_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    exp_sg_name        VARCHAR(255)                NOT NULL,
    exp_mg_id          UUID,
    CONSTRAINT pk_expense_sub_groups PRIMARY KEY (id)
);

ALTER TABLE expense_sub_groups
    ADD CONSTRAINT uc_expense_sub_groups_exp_sg_name UNIQUE (exp_sg_name);

CREATE INDEX idx_expense_sub_group_name ON expense_sub_groups (exp_sg_name);

ALTER TABLE expense_sub_groups
    ADD CONSTRAINT FK_EXPENSE_SUB_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE expense_sub_groups
    ADD CONSTRAINT FK_EXPENSE_SUB_GROUPS_ON_EXP_MG FOREIGN KEY (exp_mg_id) REFERENCES expense_main_groups (id);

ALTER TABLE expense_sub_groups
    ADD CONSTRAINT FK_EXPENSE_SUB_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);