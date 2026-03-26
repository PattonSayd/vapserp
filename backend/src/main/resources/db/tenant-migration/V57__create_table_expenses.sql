CREATE TABLE expenses
(
    id                        UUID                        NOT NULL,
    deleted                   BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                UUID,
    created_by                UUID,
    created_date              TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date        TIMESTAMP WITHOUT TIME ZONE,
    modified_by               UUID,
    exp_code                  VARCHAR(50)                 NOT NULL,
    exp_name                  VARCHAR(100)                NOT NULL,
    exp_foreign_name          VARCHAR(100),
    exp_tax_code              VARCHAR(100),
    exp_main_group_id         UUID,
    exp_sub_group_id          UUID,
    exp_unit_id               UUID,
    exp_tax_id                UUID,
    exp_accounting_account_id UUID,
    CONSTRAINT pk_expenses PRIMARY KEY (id)
);

ALTER TABLE expenses
    ADD CONSTRAINT uc_expenses_exp_code UNIQUE (exp_code);

ALTER TABLE expenses
    ADD CONSTRAINT uc_expenses_exp_name UNIQUE (exp_name);

CREATE INDEX idx_expense_name ON expenses (exp_name);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_EXP_CUSTOMER FOREIGN KEY (exp_accounting_account_id) REFERENCES accounting_accounts (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_EXP_MAIN_GROUP FOREIGN KEY (exp_main_group_id) REFERENCES expense_main_groups (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_EXP_SUB_GROUP FOREIGN KEY (exp_sub_group_id) REFERENCES expense_sub_groups (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_EXP_TAX FOREIGN KEY (exp_tax_id) REFERENCES taxes (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_EXP_UNIT FOREIGN KEY (exp_unit_id) REFERENCES units (id);

ALTER TABLE expenses
    ADD CONSTRAINT FK_EXPENSES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);