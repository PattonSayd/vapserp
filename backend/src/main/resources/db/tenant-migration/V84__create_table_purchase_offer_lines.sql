CREATE TABLE purchase_offer_lines
(
    id                            UUID                        NOT NULL,
    deleted                       BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                    UUID,
    created_by                    UUID,
    created_date                  TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date            TIMESTAMP WITHOUT TIME ZONE,
    modified_by                   UUID,
    prof_purchase_request_id      UUID                        NOT NULL,
    prof_delivery_date            date,
    prof_delivery_type            UUID,
    prof_line_number              INTEGER                     NOT NULL,
    prof_item_type                INTEGER DEFAULT 0           NOT NULL,
    prof_item_code                UUID                        NOT NULL,
    prof_unit_id                  UUID                        NOT NULL,
    prof_quantity                 DECIMAL                     NOT NULL,
    prof_unit_price               DECIMAL                     NOT NULL,
    prof_sub_total                DECIMAL                     NOT NULL,
    prof_discount                 DECIMAL                     NOT NULL,
    prof_net                      DECIMAL                     NOT NULL,
    prof_promotion_amount         DECIMAL                     NOT NULL,
    prof_gift_amount              DECIMAL                     NOT NULL,
    prof_tax_id                   UUID,
    prof_vat_amount               DECIMAL                     NOT NULL,
    prof_excise_tax_type_id       UUID,
    prof_excies_tax_amount        DECIMAL                     NOT NULL,
    prof_road_tax_amount          DECIMAL                     NOT NULL,
    prof_omv_tax_type_id          UUID,
    prof_omv_tax_amount           DECIMAL                     NOT NULL,
    prof_omv_net_amount           DECIMAL                     NOT NULL,
    prof_currency_id              UUID                        NOT NULL,
    prof_exhange_rate             DECIMAL,
    prof_project_id               UUID,
    prof_responsibility_center_id UUID                        NOT NULL,
    prof_responsible_person       UUID,
    prof_employee_id              UUID,
    prof_description              VARCHAR(255),
    prof_purchase_id              UUID,
    prof_is_confirmed             BOOLEAN,
    prof_approver_user_id         UUID,
    prof_is_closed                BOOLEAN,
    CONSTRAINT pk_purchase_offer_lines PRIMARY KEY (id)
);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_APPROVER_USER FOREIGN KEY (prof_approver_user_id) REFERENCES users (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_CURRENCY FOREIGN KEY (prof_currency_id) REFERENCES currencies (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_DELIVERY_TYPE FOREIGN KEY (prof_delivery_type) REFERENCES delivery_types (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_EMPLOYEE FOREIGN KEY (prof_employee_id) REFERENCES employees (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_EXCISE_TAX_TYPE FOREIGN KEY (prof_excise_tax_type_id) REFERENCES taxes (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_OMV_TAX_TYPE FOREIGN KEY (prof_omv_tax_type_id) REFERENCES taxes (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_PROJECT FOREIGN KEY (prof_project_id) REFERENCES projects (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_PURCHASE FOREIGN KEY (prof_purchase_id) REFERENCES purchase_requests (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_PURCHASE_REQUEST FOREIGN KEY (prof_purchase_request_id) REFERENCES purchase_offers (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_RESPONSIBILITY_CENTER FOREIGN KEY (prof_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_RESPONSIBLE_PERSON FOREIGN KEY (prof_responsible_person) REFERENCES employees (id);

ALTER TABLE purchase_offer_lines
    ADD CONSTRAINT FK_PURCHASE_OFFER_LINES_ON_PROF_TAX FOREIGN KEY (prof_tax_id) REFERENCES taxes (id);