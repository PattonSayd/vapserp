CREATE TABLE stock_movements
(
    id                           UUID                        NOT NULL,
    deleted                      BOOLEAN  DEFAULT FALSE      NOT NULL,
    deleted_by                   UUID,
    created_by                   UUID,
    created_date                 TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date           TIMESTAMP WITHOUT TIME ZONE,
    modified_by                  UUID,
    smv_doc_date                 date                        NOT NULL,
    smv_document_serial          VARCHAR(4)                  NOT NULL,
    smv_document_number          BIGINT,
    smv_version_number           INTEGER                     NOT NULL,
    smv_movement_group_code1     UUID,
    smv_movement_group_code2     UUID,
    smv_movement_group_code3     UUID,
    smv_external_document_number VARCHAR(255),
    smv_external_document_date   date,
    smv_is_return                BOOLEAN                     NOT NULL,
    smv_account_type             SMALLINT DEFAULT 0          NOT NULL,
    smv_account_id               UUID,
    smv_branch_id                UUID,
    smv_document_type            SMALLINT                    NOT NULL,
    CONSTRAINT pk_stock_movements PRIMARY KEY (id)
);

ALTER TABLE stock_movements
    ADD CONSTRAINT uq_stock_movements_doc UNIQUE (smv_document_serial, smv_document_number, smv_document_type);

CREATE INDEX idx_stock_movements_doc_serial_number_type ON stock_movements (smv_document_serial, smv_document_number, smv_document_type);

ALTER TABLE stock_movements
    ADD CONSTRAINT FK_STOCK_MOVEMENTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_movements
    ADD CONSTRAINT FK_STOCK_MOVEMENTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_movements
    ADD CONSTRAINT FK_STOCK_MOVEMENTS_ON_SMV_MOVEMENT_GROUP_CODE1 FOREIGN KEY (smv_movement_group_code1) REFERENCES movement_groups (id);

ALTER TABLE stock_movements
    ADD CONSTRAINT FK_STOCK_MOVEMENTS_ON_SMV_MOVEMENT_GROUP_CODE2 FOREIGN KEY (smv_movement_group_code2) REFERENCES movement_groups (id);

ALTER TABLE stock_movements
    ADD CONSTRAINT FK_STOCK_MOVEMENTS_ON_SMV_MOVEMENT_GROUP_CODE3 FOREIGN KEY (smv_movement_group_code3) REFERENCES movement_groups (id);