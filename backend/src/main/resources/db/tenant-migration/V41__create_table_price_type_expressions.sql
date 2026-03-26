CREATE TABLE price_type_expressions
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    price_type_id      UUID,
    operator           INTEGER                     NOT NULL CHECK (operator IN (0, 1, 2, 3)),
    value              DECIMAL                     NOT NULL,
    CONSTRAINT pk_price_type_expressions PRIMARY KEY (id)
);

ALTER TABLE price_type_expressions
    ADD CONSTRAINT uc_priceTypeId_and_operator UNIQUE (price_type_id, operator);

ALTER TABLE price_type_expressions
    ADD CONSTRAINT FK_PRICE_TYPE_EXPRESSIONS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE price_type_expressions
    ADD CONSTRAINT FK_PRICE_TYPE_EXPRESSIONS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE price_type_expressions
    ADD CONSTRAINT FK_PRICE_TYPE_EXPRESSIONS_ON_PRICE_TYPE FOREIGN KEY (price_type_id) REFERENCES price_types (id);

ALTER TABLE price_types
    ADD CONSTRAINT fk_price_types_on_price_type_expression
        FOREIGN KEY (price_type_expression_id)
            REFERENCES price_type_expressions (id);