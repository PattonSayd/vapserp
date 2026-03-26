CREATE TABLE purchase_return_request_line
(
    id                           UUID                        NOT NULL,
    deleted                      BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                   UUID,
    created_by                   UUID,
    created_date                 TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date           TIMESTAMP WITHOUT TIME ZONE,
    modified_by                  UUID,
    prr_header_id                UUID                        NOT NULL,
    prr_stock_id                 UUID                        NOT NULL,
    prr_quantity                 DOUBLE PRECISION            NOT NULL,
    prr_unit_id                  UUID                        NOT NULL,
    prr_unit_price               DOUBLE PRECISION            NOT NULL,
    prr_sub_total                DOUBLE PRECISION            NOT NULL,
    prr_discount_amount          DOUBLE PRECISION            NOT NULL,
    prr_expense_amount           DOUBLE PRECISION            NOT NULL,
    prr_total                    DOUBLE PRECISION            NOT NULL,
    prr_price_type_id            UUID,
    prr_returned_quantity        DOUBLE PRECISION            NOT NULL,
    prr_description              VARCHAR(100),
    prr_currency_id              UUID                        NOT NULL,
    prr_exchange_rate            DOUBLE PRECISION            NOT NULL,
    prr_responsibility_center_id UUID,
    prr_project_id               UUID,
    prr_batch_id                 UUID,
    prr_responsible_person_id    UUID,
    prr_approver_user_id         UUID,
    prr_is_closed_flag           BOOLEAN,
    prr_closing_reason_id        UUID,
    CONSTRAINT pk_purchase_return_request_line PRIMARY KEY (id)
);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_APPROVER_USER FOREIGN KEY (prr_approver_user_id) REFERENCES users (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_BATCH FOREIGN KEY (prr_batch_id) REFERENCES batches (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_CLOSING_REASON FOREIGN KEY (prr_closing_reason_id) REFERENCES closing_reasons (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_CURRENCY FOREIGN KEY (prr_currency_id) REFERENCES currencies (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_HEADER FOREIGN KEY (prr_header_id) REFERENCES purchase_return_request (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_PRICE_TYPE FOREIGN KEY (prr_price_type_id) REFERENCES price_types (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_PROJECT FOREIGN KEY (prr_project_id) REFERENCES projects (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_RESPONSIBILITY_CENTER FOREIGN KEY (prr_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_RESPONSIBLE_PERSON FOREIGN KEY (prr_responsible_person_id) REFERENCES employees (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_STOCK FOREIGN KEY (prr_stock_id) REFERENCES stocks (id);

ALTER TABLE purchase_return_request_line
    ADD CONSTRAINT FK_PURCHASE_RETURN_REQUEST_LINE_ON_PRR_UNIT FOREIGN KEY (prr_unit_id) REFERENCES stock_units (id);