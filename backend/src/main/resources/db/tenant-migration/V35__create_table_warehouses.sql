CREATE TABLE warehouses
(
    id                       UUID                        NOT NULL,
    deleted                  BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by               UUID,
    created_by               UUID,
    created_date             TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date       TIMESTAMP WITHOUT TIME ZONE,
    modified_by              UUID,
    name                     VARCHAR(200)                NOT NULL,
    type                     SMALLINT  NOT NULL CHECK (type IN
                                                       (0,1,2)),
    responsibility_center_id UUID,
    tel_number               VARCHAR(200),
    address                  VARCHAR(200),
    longitude                VARCHAR(255),
    latitude                 VARCHAR(255),
    total_area               DECIMAL,
    total_volume             DECIMAL,
    allow_negative_stock     SMALLINT,
    CONSTRAINT pk_warehouses PRIMARY KEY (id)
);

ALTER TABLE warehouses
    ADD CONSTRAINT uc_warehouses_name UNIQUE (name);

CREATE INDEX idx_warehouse_name ON warehouses (name);

ALTER TABLE warehouses
    ADD CONSTRAINT FK_WAREHOUSES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE warehouses
    ADD CONSTRAINT FK_WAREHOUSES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE warehouses
    ADD CONSTRAINT FK_WAREHOUSES_ON_RESPONSIBILITY_CENTER FOREIGN KEY (responsibility_center_id) REFERENCES responsibility_centers (id);

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_WAREHOUSE FOREIGN KEY (warehouse_id) REFERENCES warehouses (id);