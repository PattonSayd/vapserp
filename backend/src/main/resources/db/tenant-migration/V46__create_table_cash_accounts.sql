CREATE TABLE cash_accounts
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(20)                 NOT NULL,
    CONSTRAINT pk_cash_accounts PRIMARY KEY (id)
);

ALTER TABLE cash_accounts
    ADD CONSTRAINT uc_cash_accounts_name UNIQUE (name);

CREATE INDEX idx_cash_account_name ON cash_accounts (name);

ALTER TABLE cash_accounts
    ADD CONSTRAINT FK_CASH_ACCOUNTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE cash_accounts
    ADD CONSTRAINT FK_CASH_ACCOUNTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_CASH_ACCOUNT FOREIGN KEY (cash_account_id) REFERENCES cash_accounts (id);

ALTER TABLE users
    ADD CONSTRAINT uc_77584fbe74cc86922be2a3560 UNIQUE (username);


