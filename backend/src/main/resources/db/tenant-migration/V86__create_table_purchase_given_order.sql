CREATE TABLE given_order
(
    id                          UUID                         NOT NULL,
    deleted                     BOOLEAN DEFAULT FALSE        NOT NULL,
    deleted_by                  UUID,
    created_by                  UUID,
    created_date                TIMESTAMP WITHOUT TIME ZONE  NOT NULL,
    last_modified_date          TIMESTAMP WITHOUT TIME ZONE,
    modified_by                 UUID,
    gord_movement_group1        UUID,
    gord_movement_group2        UUID,
    gord_movement_group3        UUID,
    gord_order_date             date    DEFAULT CURRENT_DATE NOT NULL,
    gord_document_serial        VARCHAR(4),
    gord_document_number        BIGINT,
    gord_external_document_no   VARCHAR(50),
    gord_external_document_date date,
    gord_supplier_id            UUID,
    gord_adress_id              UUID,
    CONSTRAINT pk_given_order PRIMARY KEY (id)
);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_GORD_ADRESS FOREIGN KEY (gord_adress_id) REFERENCES addresses (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_GORD_MOVEMENT_GROUP1 FOREIGN KEY (gord_movement_group1) REFERENCES movement_groups (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_GORD_MOVEMENT_GROUP2 FOREIGN KEY (gord_movement_group2) REFERENCES movement_groups (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_GORD_MOVEMENT_GROUP3 FOREIGN KEY (gord_movement_group3) REFERENCES movement_groups (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_GORD_SUPPLIER FOREIGN KEY (gord_supplier_id) REFERENCES customers (id);

ALTER TABLE given_order
    ADD CONSTRAINT FK_GIVEN_ORDER_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);