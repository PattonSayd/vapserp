CREATE TABLE additional_details
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted            BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by         UUID,
    modified_by        UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    detail_key         VARCHAR(50),
    detail_value       VARCHAR(500),
    customer_id        UUID,
    store_branch_id    UUID,
    deleted_by         UUID,
    CONSTRAINT pk_additional_details PRIMARY KEY (id)
);

ALTER TABLE additional_details
    ADD CONSTRAINT FK_ADDITIONAL_DETAILS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE additional_details
    ADD CONSTRAINT FK_ADDITIONAL_DETAILS_ON_CUSTOMER FOREIGN KEY (customer_id) REFERENCES customers (id);

ALTER TABLE additional_details
    ADD CONSTRAINT FK_ADDITIONAL_DETAILS_ON_STORE_BRANCH FOREIGN KEY (store_branch_id) REFERENCES store_branches (id);

ALTER TABLE additional_details
    ADD CONSTRAINT uk_customer_store_detail_key UNIQUE (customer_id, store_branch_id, detail_key);