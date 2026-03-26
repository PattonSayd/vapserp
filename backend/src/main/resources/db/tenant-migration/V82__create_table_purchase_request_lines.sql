CREATE TABLE purchase_request_lines
(
    id                            UUID                        NOT NULL,
    deleted                       BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                    UUID,
    created_by                    UUID,
    created_date                  TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date            TIMESTAMP WITHOUT TIME ZONE,
    modified_by                   UUID,
    pred_purchase_request_id      UUID                        NOT NULL,
    pred_delivery_date            date                        NOT NULL,
    pred_line_number              INTEGER                     NOT NULL,
    pred_item_type                SMALLINT                    NOT NULL,
    pred_item_id                  UUID                        NOT NULL,
    pred_unit_id                  UUID                        NOT NULL,
    pred_quantity                 DECIMAL                     NOT NULL,
    pred_delivered_quantity       DECIMAL                     NOT NULL,
    pred_warehouse_id             UUID                        NOT NULL,
    pred_responsibility_center_id UUID,
    pred_project_id               UUID,
    pred_description              VARCHAR(100),
    pred_batch_id                 UUID,
    pred_requested_by             UUID,
    pred_is_confirmed             BOOLEAN,
    pred_closing_reason_id        UUID,
    pred_approver_user_id         UUID,
    pred_is_closed                BOOLEAN,
    CONSTRAINT pk_purchase_request_lines PRIMARY KEY (id)
);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_APPROVER_USER FOREIGN KEY (pred_approver_user_id) REFERENCES users (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_BATCH FOREIGN KEY (pred_batch_id) REFERENCES batches (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_CLOSING_REASON FOREIGN KEY (pred_closing_reason_id) REFERENCES closing_reasons (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_PROJECT FOREIGN KEY (pred_project_id) REFERENCES projects (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_PURCHASE_REQUEST FOREIGN KEY (pred_purchase_request_id) REFERENCES purchase_requests (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_REQUESTED_BY FOREIGN KEY (pred_requested_by) REFERENCES employees (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_RESPONSIBILITY_CENTER FOREIGN KEY (pred_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_UNIT FOREIGN KEY (pred_unit_id) REFERENCES units (id);

ALTER TABLE purchase_request_lines
    ADD CONSTRAINT FK_PURCHASE_REQUEST_LINES_ON_PRED_WAREHOUSE FOREIGN KEY (pred_warehouse_id) REFERENCES warehouses (id);