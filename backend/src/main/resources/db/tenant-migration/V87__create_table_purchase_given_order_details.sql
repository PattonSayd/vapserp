CREATE TABLE given_order_details
(
    id                            UUID                        NOT NULL,
    deleted                       BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                    UUID,
    created_by                    UUID,
    created_date                  TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date            TIMESTAMP WITHOUT TIME ZONE,
    modified_by                   UUID,
    gord_line_number              INTEGER                     NOT NULL,
    gord_id                       UUID                        NOT NULL,
    gord_responsible_person_id    UUID,
    gord_item_type                SMALLINT                    NOT NULL,
    gord_item_code                UUID                        NOT NULL,
    gord_item_quantity            DECIMAL                     NOT NULL,
    gord_unit_id                  UUID                        NOT NULL,
    gord_delivery_date            date,
    gord_init_price               DECIMAL                     NOT NULL,
    gord_delivered_quantity       DECIMAL                     NOT NULL,
    gord_sub_total                DECIMAL                     NOT NULL,
    gord_discount                 DECIMAL                     NOT NULL,
    gord_promotion_amount         DECIMAL                     NOT NULL,
    gord_gift_amount              DECIMAL                     NOT NULL,
    gord_tax_id                   UUID,
    gord_vat_amount               DECIMAL(19, 4)              NOT NULL,
    gord_excise_tax_id            UUID,
    gord_excise_tax_amount        DECIMAL                     NOT NULL,
    gord_road_tax_amountt         DECIMAL                     NOT NULL,
    gord_omv_tax_id               UUID,
    gord_omv_tax_amount           DECIMAL                     NOT NULL,
    gord_net_amount               DECIMAL                     NOT NULL,
    gord_description              VARCHAR(100)                NOT NULL,
    gord_warehouse_id             UUID,
    gord_user_id                  UUID,
    gord_responsibility_center_id UUID,
    gord_currency_id              UUID,
    gord_exchange_rate            VARCHAR(255)                NOT NULL,
    gord_is_confirmed             BOOLEAN                     NOT NULL,
    gord_is_close                 BOOLEAN                     NOT NULL,
    gord_delivery_type_id         UUID,
    gord_purchase_request_id      UUID,
    "gord_purchase_offer _id"     UUID,
    gord_vat_type_id              UUID,
    "gord_batch _id"              UUID,
    "gord_project _id"            UUID,
    "gord_approver _id"           UUID,
    "gord_closing_reason _id"     UUID,
    gord_import_file              UUID,
    CONSTRAINT pk_given_order_details PRIMARY KEY (id)
);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD FOREIGN KEY (gord_id) REFERENCES given_order (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_APPROVER_ FOREIGN KEY ("gord_approver _id") REFERENCES users (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_BATCH_ FOREIGN KEY ("gord_batch _id") REFERENCES batches (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_CLOSING_REASON_ FOREIGN KEY ("gord_closing_reason _id") REFERENCES closing_reasons (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_CURRENCY FOREIGN KEY (gord_currency_id) REFERENCES currencies (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_DELIVERY_TYPE FOREIGN KEY (gord_delivery_type_id) REFERENCES delivery_types (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_EXCISE_TAX FOREIGN KEY (gord_excise_tax_id) REFERENCES taxes (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_IMPORT_FILE FOREIGN KEY (gord_import_file) REFERENCES imf_import_files (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_OMV_TAX FOREIGN KEY (gord_omv_tax_id) REFERENCES taxes (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_PROJECT_ FOREIGN KEY ("gord_project _id") REFERENCES projects (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_PURCHASE_OFFER_ FOREIGN KEY ("gord_purchase_offer _id") REFERENCES purchase_offers (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_PURCHASE_REQUEST FOREIGN KEY (gord_purchase_request_id) REFERENCES purchase_requests (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_RESPONSIBILITY_CENTER FOREIGN KEY (gord_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_RESPONSIBLE_PERSON FOREIGN KEY (gord_responsible_person_id) REFERENCES employees (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_TAX FOREIGN KEY (gord_tax_id) REFERENCES taxes (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_USER FOREIGN KEY (gord_user_id) REFERENCES users (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_VAT_TYPE FOREIGN KEY (gord_vat_type_id) REFERENCES taxes (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_GORD_WAREHOUSE FOREIGN KEY (gord_warehouse_id) REFERENCES warehouses (id);

ALTER TABLE given_order_details
    ADD CONSTRAINT FK_GIVEN_ORDER_DETAILS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);