CREATE TABLE bank_accounts
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(20)                 NOT NULL,
    CONSTRAINT pk_bank_accounts PRIMARY KEY (id)
);

ALTER TABLE bank_accounts
    ADD CONSTRAINT uc_bank_accounts_name UNIQUE (name);

CREATE INDEX idx_bank_account_name ON bank_accounts (name);

ALTER TABLE bank_accounts
    ADD CONSTRAINT FK_BANK_ACCOUNTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE bank_accounts
    ADD CONSTRAINT FK_BANK_ACCOUNTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_BANK_ACCOUNT FOREIGN KEY (bank_account_id) REFERENCES bank_accounts (id);


