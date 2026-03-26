CREATE TABLE customers_main_groups
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted            BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    modified_by        UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    name               VARCHAR(100)                NOT NULL,
    deleted_by UUID,
    CONSTRAINT pk_customers_main_groups PRIMARY KEY (id)
);

CREATE INDEX idx_customer_main_group_name ON customers_main_groups (name);

ALTER TABLE customers_main_groups
    ADD CONSTRAINT FK_CUSTOMERS_MAIN_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);