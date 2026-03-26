CREATE TABLE closing_reasons
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    cls_name           VARCHAR(100)                NOT NULL,
    cls_description    VARCHAR(200),
    CONSTRAINT pk_closing_reasons PRIMARY KEY (id)
);

CREATE INDEX idx_cls_name ON closing_reasons (cls_name);

ALTER TABLE closing_reasons
    ADD CONSTRAINT FK_CLOSING_REASONS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE closing_reasons
    ADD CONSTRAINT FK_CLOSING_REASONS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);
