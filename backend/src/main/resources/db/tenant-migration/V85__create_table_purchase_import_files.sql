CREATE TABLE imf_import_files
(
    id                                UUID                        NOT NULL,
    deleted                           BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                        UUID,
    created_by                        UUID,
    created_date                      TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date                TIMESTAMP WITHOUT TIME ZONE,
    modified_by                       UUID,
    imf_line_code                     VARCHAR(50)                 NOT NULL,
    imf_line_name                     VARCHAR(100)                NOT NULL,
    imf_line_description              VARCHAR(100),
    imf_customer                      UUID                        NOT NULL,
    imf_area                          UUID,
    imf_custom                        UUID,
    imf_accounting_group              UUID,
    imf_expense_distribution_criteria SMALLINT                    NOT NULL,
    CONSTRAINT pk_imf_import_files PRIMARY KEY (id)
);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_IMF_ACCOUNTING_GROUP FOREIGN KEY (imf_accounting_group) REFERENCES import_accounting_groups (id);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_IMF_AREA FOREIGN KEY (imf_area) REFERENCES areas (id);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_IMF_CUSTOM FOREIGN KEY (imf_custom) REFERENCES customs (id);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_IMF_CUSTOMER FOREIGN KEY (imf_customer) REFERENCES customers (id);

ALTER TABLE imf_import_files
    ADD CONSTRAINT FK_IMF_IMPORT_FILES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);