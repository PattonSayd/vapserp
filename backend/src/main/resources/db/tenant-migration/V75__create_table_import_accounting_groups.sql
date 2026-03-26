

CREATE TABLE import_accounting_groups
(
    id                    UUID                        NOT NULL,
    deleted               BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by            UUID,
    created_by            UUID,
    created_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date    TIMESTAMP WITHOUT TIME ZONE,
    modified_by           UUID,
    iag_name              VARCHAR(100)                NOT NULL,
    iag_freight_expense   UUID                         NOT NULL,
    iag_insurance_expense UUID                        NOT NULL,
    iag_custom_expense    UUID                        NOT NULL,
    iag_bank_expense      UUID                        NOT NULL,
    iag_other_expense1    UUID                        NOT NULL,
    iag_other_expense2    UUID                        NOT NULL,
    iag_other_expense3    UUID                        NOT NULL,
    iag_other_expense4    UUID                        NOT NULL,
    iag_other_expense5    UUID                        NOT NULL,
    CONSTRAINT pk_import_accounting_groups PRIMARY KEY (id)
);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_BANK_EXPENSE FOREIGN KEY (iag_bank_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_CUSTOM_EXPENSE FOREIGN KEY (iag_custom_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_FREIGHT_EXPENSE FOREIGN KEY (iag_freight_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_INSURANCE_EXPENSE FOREIGN KEY (iag_insurance_expense) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_OTHER_EXPENSE1 FOREIGN KEY (iag_other_expense1) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_OTHER_EXPENSE2 FOREIGN KEY (iag_other_expense2) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_OTHER_EXPENSE3 FOREIGN KEY (iag_other_expense3) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_OTHER_EXPENSE4 FOREIGN KEY (iag_other_expense4) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_IAG_OTHER_EXPENSE5 FOREIGN KEY (iag_other_expense5) REFERENCES accounting_accounts (id);

ALTER TABLE import_accounting_groups
    ADD CONSTRAINT FK_IMPORT_ACCOUNTING_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

