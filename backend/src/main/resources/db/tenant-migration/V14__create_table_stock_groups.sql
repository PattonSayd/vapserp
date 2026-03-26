CREATE TABLE stock_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    ref_id             UUID,
    name               VARCHAR(50),
    modified_by        UUID,
    deleted_by UUID,
    CONSTRAINT pk_stock_groups PRIMARY KEY (id)
);



ALTER TABLE stock_groups
    ADD CONSTRAINT FK_STOCK_GROUPS_ON_UPDATED_BY FOREIGN KEY (modified_by) REFERENCES users (id);
