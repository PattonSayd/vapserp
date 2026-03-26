CREATE TABLE fixed_assets_accounting_group
(
    id                                    UUID                        NOT NULL,
    deleted                               BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                            UUID,
    created_by                            UUID,
    created_date                          TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date                    TIMESTAMP WITHOUT TIME ZONE,
    modified_by                           UUID,
    fag_name                              VARCHAR(100)                NOT NULL,
    fag_fixed_asset_account_code          UUID                        NOT NULL,
    fag_depreciation_expense_account_code UUID                        NOT NULL,
    fag_sales_profit_account_code         UUID                        NOT NULL,
    CONSTRAINT pk_fixed_assets_accounting_group PRIMARY KEY (id)
);

ALTER TABLE fixed_assets_accounting_group
    ADD CONSTRAINT FK_FIXEDASSETSACCOUNTINGGROUP_ON_FAGDEPRECIATIONEXPENSEACCOUNTC FOREIGN KEY (fag_depreciation_expense_account_code) REFERENCES accounting_accounts (id);

ALTER TABLE fixed_assets_accounting_group
    ADD CONSTRAINT FK_FIXEDASSETSACCOUNTINGGROUP_ON_FAGFIXEDASSETACCOUNTCODE FOREIGN KEY (fag_fixed_asset_account_code) REFERENCES accounting_accounts (id);

ALTER TABLE fixed_assets_accounting_group
    ADD CONSTRAINT FK_FIXEDASSETSACCOUNTINGGROUP_ON_FAGSALESPROFITACCOUNTCODE FOREIGN KEY (fag_sales_profit_account_code) REFERENCES accounting_accounts (id);

ALTER TABLE fixed_assets_accounting_group
    ADD CONSTRAINT FK_FIXED_ASSETS_ACCOUNTING_GROUP_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE fixed_assets_accounting_group
    ADD CONSTRAINT FK_FIXED_ASSETS_ACCOUNTING_GROUP_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);