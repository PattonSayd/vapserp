CREATE TABLE batches
(
    id                     UUID                        NOT NULL,
    deleted                BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by             UUID,
    created_by             UUID,
    created_date           TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date     TIMESTAMP WITHOUT TIME ZONE,
    modified_by            UUID,
    btch_code              VARCHAR(50)                 NOT NULL,
    btch_stock_id          UUID,
    btch_manufacturer_date date                        NOT NULL,
    btch_expire_date       date,
    btch_description       VARCHAR(255),
    btch_gross_weight      DECIMAL(18, 3),
    btch_net_weight        DECIMAL(18, 3),
    btch_width             DECIMAL(12, 3),
    btch_length            DECIMAL(12, 3),
    btch_height            DECIMAL(12, 3),
    btch_specific_gravity  DECIMAL(12, 6),
    btch_custom_code1      VARCHAR(100),
    btch_custom_code2      VARCHAR(100),
    btch_custom_code3      VARCHAR(100),
    btch_custom_code4      VARCHAR(100),
    btch_custom_code5      VARCHAR(100),
    btch_custom_code6      VARCHAR(100),
    btch_custom_code7      VARCHAR(100),
    btch_custom_code8      VARCHAR(100),
    btch_custom_code9      VARCHAR(100),
    btch_custom_code10     VARCHAR(100),
    CONSTRAINT pk_batches PRIMARY KEY (id)
);

ALTER TABLE batches
    ADD CONSTRAINT FK_BATCHES_ON_BTCH_STOCK FOREIGN KEY (btch_stock_id) REFERENCES stocks (id);

ALTER TABLE batches
    ADD CONSTRAINT FK_BATCHES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE batches
    ADD CONSTRAINT FK_BATCHES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);
