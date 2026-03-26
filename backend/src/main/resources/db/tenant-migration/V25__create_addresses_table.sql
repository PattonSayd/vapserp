CREATE TABLE addresses
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted            BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    modified_by        UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    address_no         INTEGER                     NOT NULL,
    address            VARCHAR(250),
    country_id         UUID,
    city_id            UUID,
    district_id        UUID,
    street             VARCHAR(100),
    building_number    VARCHAR(20),
    latitude           VARCHAR(20),
    longitude          VARCHAR(20),
    postal_code        VARCHAR(10),
    customer_id        UUID,
    store_branch_id    UUID,
    deleted_by         UUID,
    CONSTRAINT pk_addresses PRIMARY KEY (id)
);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_CITY FOREIGN KEY (city_id) REFERENCES areas (id);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_COUNTRY FOREIGN KEY (country_id) REFERENCES areas (id);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_CUSTOMER FOREIGN KEY (customer_id) REFERENCES customers (id);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_DISTRICT FOREIGN KEY (district_id) REFERENCES areas (id);

ALTER TABLE addresses
    ADD CONSTRAINT FK_ADDRESSES_ON_STORE_BRANCH FOREIGN KEY (store_branch_id) REFERENCES store_branches (id);