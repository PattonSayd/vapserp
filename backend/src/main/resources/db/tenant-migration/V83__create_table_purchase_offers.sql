CREATE TABLE purchase_offers
(
    id                          UUID                            NOT NULL,
    deleted                     BOOLEAN    DEFAULT FALSE        NOT NULL,
    deleted_by                  UUID,
    created_by                  UUID,
    created_date                TIMESTAMP WITHOUT TIME ZONE     NOT NULL,
    last_modified_date          TIMESTAMP WITHOUT TIME ZONE,
    modified_by                 UUID,
    pred_date                   date       DEFAULT CURRENT_DATE NOT NULL,
    pred_document_serial        VARCHAR(4) DEFAULT '',
    pred_document_number        BIGINT,
    pred_external_document_no   VARCHAR(255),
    pred_external_document_date date,
    pred_account_code           VARCHAR(255),
    CONSTRAINT pk_purchase_offers PRIMARY KEY (id)
);

ALTER TABLE purchase_offers
    ADD CONSTRAINT FK_PURCHASE_OFFERS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE purchase_offers
    ADD CONSTRAINT FK_PURCHASE_OFFERS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);