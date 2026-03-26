CREATE TABLE import_accounting_group
(
    id                    UUID                        NOT NULL,
    deleted               BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by            UUID,
    created_by            UUID,
    created_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date    TIMESTAMP WITHOUT TIME ZONE,
    modified_by           UUID,
    iag_name              VARCHAR(100)                NOT NULL,
    iag_freight_expense   UUID                        NOT NULL,
    iag_insurance_expense UUID                        NOT NULL,
    iag_customs_expense   UUID                        NOT NULL,
    iag_bank_expense      UUID                        NOT NULL,
    iag_other_expense_1   UUID                        NOT NULL,
    iag_other_expense_2   UUID                        NOT NULL,
    iag_other_expense_3   UUID                        NOT NULL,
    iag_other_expense_4   UUID                        NOT NULL,
    iag_other_expense_5   UUID                        NOT NULL,
    CONSTRAINT pk_import_accounting_group PRIMARY KEY (id)
);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_BANK_EXPENSE FOREIGN KEY (iag_bank_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_CUSTOMS_EXPENSE FOREIGN KEY (iag_customs_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_FREIGHT_EXPENSE FOREIGN KEY (iag_freight_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_INSURANCE_EXPENSE FOREIGN KEY (iag_insurance_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_OTHER_EXPENSE_1 FOREIGN KEY (iag_other_expense_1) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_OTHER_EXPENSE_2 FOREIGN KEY (iag_other_expense_2) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_OTHER_EXPENSE_3 FOREIGN KEY (iag_other_expense_3) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_OTHER_EXPENSE_4 FOREIGN KEY (iag_other_expense_4) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_IAG_OTHER_EXPENSE_5 FOREIGN KEY (iag_other_expense_5) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_group
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUP_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);