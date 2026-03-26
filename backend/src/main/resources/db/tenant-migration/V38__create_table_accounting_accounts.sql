CREATE TABLE accounting_accounts
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    acc_name           VARCHAR(255)                NOT NULL,
    CONSTRAINT pk_accounting_accounts PRIMARY KEY (id)
);

ALTER TABLE accounting_accounts
    ADD CONSTRAINT uc_accounting_accounts_acc_name UNIQUE (acc_name);

CREATE INDEX idx_accounting_accounts_name ON accounting_accounts (acc_name);

ALTER TABLE accounting_accounts
    ADD CONSTRAINT FK_ACCOUNTING_ACCOUNTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE accounting_accounts
    ADD CONSTRAINT FK_ACCOUNTING_ACCOUNTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);