CREATE TABLE purchase_requests
(
    id                          UUID                            NOT NULL,
    deleted                     BOOLEAN    DEFAULT FALSE        NOT NULL,
    deleted_by                  UUID,
    created_by                  UUID,
    created_date                TIMESTAMP WITHOUT TIME ZONE     NOT NULL,
    last_modified_date          TIMESTAMP WITHOUT TIME ZONE,
    modified_by                 UUID,
    pred_movement_group1        UUID,
    pred_movement_group2        UUID,
    pred_movement_group3        UUID,
    pred_date                   date       DEFAULT CURRENT_DATE NOT NULL,
    pred_document_serial        VARCHAR(4) DEFAULT '',
    pred_document_number        BIGINT,
    pred_external_document_no   VARCHAR(255),
    pred_external_document_date date,
    CONSTRAINT pk_purchase_requests PRIMARY KEY (id)
);

ALTER TABLE purchase_requests
    ADD CONSTRAINT FK_PURCHASE_REQUESTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_requests
    ADD CONSTRAINT FK_PURCHASE_REQUESTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE purchase_requests
    ADD CONSTRAINT FK_PURCHASE_REQUESTS_ON_PRED_MOVEMENT_GROUP1 FOREIGN KEY (pred_movement_group1) REFERENCES movement_groups (id);

ALTER TABLE purchase_requests
    ADD CONSTRAINT FK_PURCHASE_REQUESTS_ON_PRED_MOVEMENT_GROUP2 FOREIGN KEY (pred_movement_group2) REFERENCES movement_groups (id);

ALTER TABLE purchase_requests
    ADD CONSTRAINT FK_PURCHASE_REQUESTS_ON_PRED_MOVEMENT_GROUP3 FOREIGN KEY (pred_movement_group3) REFERENCES movement_groups (id);