CREATE TABLE inter_warehouse_order
(
    id                    UUID                        NOT NULL,
    deleted               BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by            UUID,
    created_by            UUID,
    created_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date    TIMESTAMP WITHOUT TIME ZONE,
    modified_by           UUID,
    iwo_date              date                        NOT NULL,
    iwo_delivery_date     date,
    iwo_document_serial   VARCHAR(4)                  NOT NULL,
    iwo_document_number   BIGINT                      NOT NULL,
    iwo_external_doc_no   VARCHAR(255),
    iwo_external_doc_date date,
    iwo_from_warehouse_id UUID                        NOT NULL,
    iwo_to_warehouse_id   UUID                        NOT NULL,
    CONSTRAINT pk_inter_warehouse_order PRIMARY KEY (id)
);

ALTER TABLE inter_warehouse_order
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE inter_warehouse_order
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_ON_IWO_FROM_WAREHOUSE FOREIGN KEY (iwo_from_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE inter_warehouse_order
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_ON_IWO_TO_WAREHOUSE FOREIGN KEY (iwo_to_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE inter_warehouse_order
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);