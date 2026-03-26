CREATE TABLE customers
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted            BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    modified_by        UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    code               VARCHAR(20)                 NOT NULL,
    name               VARCHAR(150)                NOT NULL,
    tin                VARCHAR(20),
    party_type         INTEGER                     NOT NULL CHECK (party_type IN (0, 1, 2, 3)),
    business_type      INTEGER                     NOT NULL CHECK (business_type IN
                                                                   (0, 1, 2, 3, 4)),
    currency_id        UUID,
    chain_of_stores    BOOLEAN                              DEFAULT FALSE NOT NULL,
    representative_id  UUID,
    main_group_id      UUID,
    sub_group_id       UUID,
    region_id          UUID,
    omv_tax_type       UUID,
    price_type_id      UUID,
    deleted_by         UUID,
    CONSTRAINT pk_customers PRIMARY KEY (id)
);

ALTER TABLE customers
    ADD CONSTRAINT uc_customers_code UNIQUE (code);

CREATE INDEX idx_customer_code ON customers (code);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_CURRENCY FOREIGN KEY (currency_id) REFERENCES currencies (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_MAINGROUP FOREIGN KEY (main_group_id) REFERENCES customers_main_groups (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_PRICETYPE FOREIGN KEY (price_type_id) REFERENCES price_types (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_REGION FOREIGN KEY (region_id) REFERENCES areas (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_REPRESENTATIVE FOREIGN KEY (representative_id) REFERENCES employees (id);

ALTER TABLE customers
    ADD CONSTRAINT FK_CUSTOMERS_ON_SUBGROUP FOREIGN KEY (sub_group_id) REFERENCES customer_sub_groups (id);

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_CUSTOMER FOREIGN KEY (customer_id) REFERENCES customers (id);