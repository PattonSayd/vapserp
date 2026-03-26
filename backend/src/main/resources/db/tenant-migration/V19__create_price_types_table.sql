CREATE TABLE price_types
(
    id                       UUID                        NOT NULL DEFAULT gen_random_uuid(),
    deleted                  BOOLEAN                     NOT NULL DEFAULT FALSE,
    created_by               UUID,
    modified_by              UUID,
    created_date             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_modified_date       TIMESTAMP WITHOUT TIME ZONE          DEFAULT CURRENT_TIMESTAMP,
    name                     VARCHAR(100)                NOT NULL,
    expiration_date          TIMESTAMP WITHOUT TIME ZONE,
    include_tax              BOOLEAN                     NOT NULL DEFAULT FALSE,
    calculation_type         INTEGER                     NOT NULL CHECK (calculation_type IN (0, 1)),
    price_type_expression_id UUID,
    deleted_by               UUID,
    CONSTRAINT pk_price_types PRIMARY KEY (id)
);

ALTER TABLE price_types
    ADD CONSTRAINT FK_PRICE_TYPES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);
