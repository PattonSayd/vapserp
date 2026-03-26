CREATE TABLE inter_warehouse_order_line
(
    id                           UUID                        NOT NULL,
    deleted                      BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by                   UUID,
    created_by                   UUID,
    created_date                 TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date           TIMESTAMP WITHOUT TIME ZONE,
    modified_by                  UUID,
    iwo_order                    UUID,
    iwo_line_no                  INTEGER                     NOT NULL,
    iwo_stock_id                 UUID                        NOT NULL,
    iwo_quantity                 DOUBLE PRECISION            NOT NULL,
    iwo_unit_id                  UUID                        NOT NULL,
    iwo_unit_price               DOUBLE PRECISION            NOT NULL,
    iwo_amount                   DOUBLE PRECISION            NOT NULL,
    iwo_delivered_quantity       DOUBLE PRECISION,
    iwo_description              VARCHAR(100),
    iwo_purchase_request_id      UUID,
    iwo_is_closed                BOOLEAN,
    iwo_closing_reason_id        UUID,
    iwo_project_id               UUID,
    iwo_responsibility_center_id UUID,
    CONSTRAINT pk_inter_warehouse_order_line PRIMARY KEY (id)
);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_CLOSING_REASON FOREIGN KEY (iwo_closing_reason_id) REFERENCES closing_reasons (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_ORDER FOREIGN KEY (iwo_order) REFERENCES inter_warehouse_order (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_PROJECT FOREIGN KEY (iwo_project_id) REFERENCES projects (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_PURCHASE_REQUEST FOREIGN KEY (iwo_purchase_request_id) REFERENCES purchase_requests (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_RESPONSIBILITY_CENTER FOREIGN KEY (iwo_responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_STOCK FOREIGN KEY (iwo_stock_id) REFERENCES stocks (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_IWO_UNIT FOREIGN KEY (iwo_unit_id) REFERENCES stock_units (id);

ALTER TABLE inter_warehouse_order_line
    ADD CONSTRAINT FK_INTER_WAREHOUSE_ORDER_LINE_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);