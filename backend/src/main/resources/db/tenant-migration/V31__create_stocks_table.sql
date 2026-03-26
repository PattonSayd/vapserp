CREATE TABLE stocks
(
    id                      UUID                        NOT NULL,
    deleted                 BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by              UUID,
    created_by              UUID,
    created_date            TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date      TIMESTAMP WITHOUT TIME ZONE,
    modified_by             UUID,
    code                    VARCHAR(50)                 NOT NULL,
    name                    VARCHAR(200)                NOT NULL,
    short_name              VARCHAR(50),
    foreign_name            VARCHAR(200),
    type                    SMALLINT                    NOT NULL,
    main_group_id           UUID,
    sub_group_id            UUID,
    manufacturer_id         UUID,
    can_below_zero          BOOLEAN DEFAULT TRUE        NOT NULL,
    weight_product          BOOLEAN DEFAULT FALSE       NOT NULL,
    tax_number              UUID,
    tax_id                  UUID,
    excise_tax_id           UUID,
    road_tax                DECIMAL,
    serial_number_tracking  BOOLEAN DEFAULT FALSE       NOT NULL,
    tracking_partial_number BOOLEAN DEFAULT FALSE       NOT NULL,
    tracking_by_color       BOOLEAN DEFAULT FALSE       NOT NULL,
    available_for_order     BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_sale      BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_purchase  BOOLEAN DEFAULT TRUE        NOT NULL,
    available_for_return    BOOLEAN DEFAULT TRUE        NOT NULL,
    tracking_by_size        BOOLEAN DEFAULT FALSE       NOT NULL,
    color_group_id          UUID,
    size_group_id           UUID,
    category_id             UUID,
    brand_id                UUID,
    supplier_id             UUID,
    use_expired_date        BOOLEAN DEFAULT FALSE       NOT NULL,
    margin                  DECIMAL,
    min_level               BIGINT,
    max_level               BIGINT,
    tracking_by_warehouse   BOOLEAN DEFAULT FALSE       NOT NULL,
    is_disabled             BOOLEAN DEFAULT FALSE       NOT NULL,
    is_odd_only             BOOLEAN DEFAULT FALSE       NOT NULL,
    shelf_id                UUID,
    CONSTRAINT pk_stocks PRIMARY KEY (id)
);

ALTER TABLE stocks
    ADD CONSTRAINT uc_stocks_code UNIQUE (code);

CREATE INDEX idx_stock_code ON stocks (code);

CREATE INDEX idx_stock_foreign_name ON stocks (foreign_name);

CREATE INDEX idx_stock_name ON stocks (name);

CREATE INDEX idx_stock_short_name ON stocks (short_name);

CREATE INDEX idx_stock_type ON stocks (type);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_BRAND FOREIGN KEY (brand_id) REFERENCES stock_brands (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_CATEGORY FOREIGN KEY (category_id) REFERENCES stock_categories (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_COLOR_GROUP FOREIGN KEY (color_group_id) REFERENCES color_groups (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_EXCISE_TAX FOREIGN KEY (excise_tax_id) REFERENCES taxes (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_MAIN_GROUP FOREIGN KEY (main_group_id) REFERENCES stocks_main_groups (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_MANUFACTURER FOREIGN KEY (manufacturer_id) REFERENCES stock_manufacturers (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_SHELF FOREIGN KEY (shelf_id) REFERENCES shelves (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_SIZE_GROUP FOREIGN KEY (size_group_id) REFERENCES size_groups (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_SUB_GROUP FOREIGN KEY (sub_group_id) REFERENCES stock_sub_groups (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_SUPPLIER FOREIGN KEY (supplier_id) REFERENCES customers (id);

ALTER TABLE stocks
    ADD CONSTRAINT FK_STOCKS_ON_TAX FOREIGN KEY (tax_id) REFERENCES taxes (id);