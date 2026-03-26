CREATE TABLE import_documents
(
    id                                UUID                        NOT NULL,
    deleted                           BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                        UUID,
    created_by                        UUID,
    created_date                      TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date                TIMESTAMP WITHOUT TIME ZONE,
    modified_by                       UUID,
    imd_code                          VARCHAR(50)                 NOT NULL,
    imd_name                          VARCHAR(100)                NOT NULL,
    imd_description                   VARCHAR(100),
    imd_customer                      UUID                        NOT NULL,
    imd_departure_country             UUID,
    customs_id                        UUID,
    accounting_group_id               UUID,
    imd_expense_distribution_criteria SMALLINT                    NOT NULL,
    CONSTRAINT pk_import_documents PRIMARY KEY (id)
);

ALTER TABLE import_documents
    ADD CONSTRAINT uc_import_documents_imd_code UNIQUE (imd_code);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_ACCOUNTINGGROUP FOREIGN KEY (accounting_group_id) REFERENCES import_accounting_group (id);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_CUSTOM FOREIGN KEY (customs_id) REFERENCES customs (id);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_IMD_CUSTOMER FOREIGN KEY (imd_customer) REFERENCES customers (id);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_IMD_DEPARTURE_COUNTRY FOREIGN KEY (imd_departure_country) REFERENCES areas (id);

ALTER TABLE import_documents
    ADD CONSTRAINT FK_IMPORT_DOCUMENTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);