CREATE TABLE store_branches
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
    representative_id  UUID,
    region_id          UUID,
    customer_id        UUID,
    deleted_by         UUID,
    CONSTRAINT pk_store_branches PRIMARY KEY (id)
);

ALTER TABLE store_branches
    ADD CONSTRAINT uc_store_branches_code UNIQUE (code);

CREATE INDEX idx_store_branch_code ON store_branches (code);

CREATE INDEX idx_store_branch_full_name ON store_branches (name);

ALTER TABLE store_branches
    ADD CONSTRAINT FK_STORE_BRANCHES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE store_branches
    ADD CONSTRAINT FK_STORE_BRANCHES_ON_CUSTOMER FOREIGN KEY (customer_id) REFERENCES customers (id);

ALTER TABLE store_branches
    ADD CONSTRAINT FK_STORE_BRANCHES_ON_REGION FOREIGN KEY (region_id) REFERENCES areas (id);

ALTER TABLE store_branches
    ADD CONSTRAINT FK_STORE_BRANCHES_ON_REPRESENTATIVE FOREIGN KEY (representative_id) REFERENCES employees (id);