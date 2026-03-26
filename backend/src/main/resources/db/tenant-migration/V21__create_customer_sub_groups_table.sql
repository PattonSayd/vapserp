CREATE TABLE customer_sub_groups
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted            BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    modified_by        UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    name               VARCHAR(100)                NOT NULL,
    main_group_id      UUID                        NOT NULL REFERENCES customers_main_groups (id),
    deleted_by UUID,
    CONSTRAINT pk_customer_sub_groups PRIMARY KEY (id)
);

CREATE INDEX idx_customer_sub_group_name ON customer_sub_groups (name);

ALTER TABLE customer_sub_groups
    ADD CONSTRAINT FK_CUSTOMER_SUB_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE customer_sub_groups
    ADD CONSTRAINT FK_CUSTOMER_SUB_GROUPS_ON_MAIN_GROUP FOREIGN KEY (main_group_id) REFERENCES customers_main_groups (id);