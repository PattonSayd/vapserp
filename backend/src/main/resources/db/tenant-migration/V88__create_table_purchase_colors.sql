CREATE TABLE purchase_colors
(
    id             UUID NOT NULL,
    prr_line_id    UUID,
    prr_offer_id   UUID,
    gord_detail_id UUID,
    pr_line_id     UUID,
    iwo_line_id    UUID,
    color_id       UUID,
    quantity       DECIMAL,
    CONSTRAINT pk_purchase_colors PRIMARY KEY (id)
);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_COLOR FOREIGN KEY (color_id) REFERENCES colors (id);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_GORD_DETAIL FOREIGN KEY (gord_detail_id) REFERENCES given_order_details (id);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_IWO_LINE FOREIGN KEY (iwo_line_id) REFERENCES inter_warehouse_order_line (id);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_PRR_LINE FOREIGN KEY (prr_line_id) REFERENCES purchase_return_request_line (id);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_PRR_OFFER FOREIGN KEY (prr_offer_id) REFERENCES purchase_offer_lines (id);

ALTER TABLE purchase_colors
    ADD CONSTRAINT FK_PURCHASE_COLORS_ON_PR_LINE FOREIGN KEY (pr_line_id) REFERENCES purchase_request_lines (id);