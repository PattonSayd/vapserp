CREATE TABLE purchase_return_request
(
    id                    UUID                        NOT NULL,
    deleted               BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by            UUID,
    created_by            UUID,
    created_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date    TIMESTAMP WITHOUT TIME ZONE,
    modified_by           UUID,
    prr_date              date                        NOT NULL,
    prr_delivery_date     date,
    prr_document_serial   VARCHAR(4)                  NOT NULL,
    prr_document_number   BIGINT                      NOT NULL,
    prr_external_doc_no   VARCHAR(255),
    prr_external_doc_date date,
    prr_supplier_id       UUID                        NOT NULL,
    prr_warehouse_id      UUID                        NOT NULL,
    CONSTRAINT pk_purchase_return_request PRIMARY KEY (id)
);

ALTER TABLE purchase_return_request
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_return_request
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE purchase_return_request
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_ON_PRR_SUPPLIER FOREIGN KEY (prr_supplier_id) REFERENCES customers (id);

ALTER TABLE purchase_return_request
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_ON_PRR_WAREHOUSE FOREIGN KEY (prr_warehouse_id) REFERENCES warehouses (id);