CREATE TABLE stock_movement_lines
(
    id                           UUID                        NOT NULL,
    deleted                      BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                   UUID,
    created_by                   UUID,
    created_date                 TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date           TIMESTAMP WITHOUT TIME ZONE,
    modified_by                  UUID,
    smv_stock_movement_id        UUID,
    smv_line_number              INTEGER                     NOT NULL,
    smv_stock_transaction_type   SMALLINT                    NOT NULL,
    smv_movement_type            SMALLINT                    NOT NULL,
    smv_document_type            SMALLINT                    NOT NULL,
    smv_delivery_date            date,
    smv_product_id               UUID,
    smv_to_warehouse_id          UUID,
    smv_from_warehouse_id        UUID,
    smv_transaction_currency     UUID,
    smv_exchange_rate            DECIMAL                     NOT NULL,
    smv_quantity                 DECIMAL                     NOT NULL,
    smv_stock_unit_id            UUID,
    smv_unit_price               DECIMAL,
    smv_sub_total                DECIMAL,
    smv_discount_amount          DECIMAL,
    smv_promotion_amount         DECIMAL,
    smv_gift_amount              DECIMAL,
    smv_vat_type_id              UUID,
    smv_vat_amount               DECIMAL,
    smv_excise_tax_type_id       UUID,
    smv_excise_tax_amount        DECIMAL,
    smv_road_tax_amount          DECIMAL,
    smv_omv_tax_type             UUID,
    smv_omv_tax_amount           DECIMAL,
    smv_net_amount               DECIMAL,
    smv_cost_price               DECIMAL,
    smv_net_weight               DECIMAL,
    smv_batch_id                 UUID,
    smv_line_description         VARCHAR(100),
    smv_order_id                 UUID,
    smv_invoice_id               UUID,
    smv_return_request_id        UUID,
    smv_reservation_id           UUID,
    smv_purchase_request_id      UUID,
    smv_project_id               UUID,
    smv_price_type_id            UUID,
    smv_shipping_warehouse_id    UUID,
    smv_shipping_delivered       BOOLEAN,
    smv_work_center_id           UUID,
    smv_responsibility_center_id UUID,
    smv_sales_person_id          UUID,
    smv_expense_id               UUID,
    CONSTRAINT pk_stock_movement_lines PRIMARY KEY (id)
);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT uq_stock_movements_doc_line UNIQUE (smv_stock_movement_id, smv_line_number);

CREATE INDEX idx_stock_movements_doc_serial_number_type_line ON stock_movement_lines (smv_stock_movement_id, smv_line_number);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_BATCH FOREIGN KEY (smv_batch_id) REFERENCES batches (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_EXCISE_TAX_TYPE FOREIGN KEY (smv_excise_tax_type_id) REFERENCES taxes (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_EXPENSE FOREIGN KEY (smv_expense_id) REFERENCES expenses (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_FROM_WAREHOUSE FOREIGN KEY (smv_from_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_OMV_TAX_TYPE FOREIGN KEY (smv_omv_tax_type) REFERENCES taxes (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_PRICE_TYPE FOREIGN KEY (smv_price_type_id) REFERENCES price_types (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_PRODUCT FOREIGN KEY (smv_product_id) REFERENCES stocks (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_PROJECT FOREIGN KEY (smv_project_id) REFERENCES projects (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_RESPONSIBILITY_CENTER FOREIGN KEY (smv_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_SALES_PERSON FOREIGN KEY (smv_sales_person_id) REFERENCES employees (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_SHIPPING_WAREHOUSE FOREIGN KEY (smv_shipping_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_STOCK_MOVEMENT FOREIGN KEY (smv_stock_movement_id) REFERENCES stock_movements (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_STOCK_UNIT FOREIGN KEY (smv_stock_unit_id) REFERENCES stock_units (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_TO_WAREHOUSE FOREIGN KEY (smv_to_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_TRANSACTION_CURRENCY FOREIGN KEY (smv_transaction_currency) REFERENCES currencies (id);

ALTER TABLE stock_movement_lines
    ADD CONSTRAINT FK_STOCK_MOVEMENT_LINES_ON_SMV_VAT_TYPE FOREIGN KEY (smv_vat_type_id) REFERENCES taxes (id);