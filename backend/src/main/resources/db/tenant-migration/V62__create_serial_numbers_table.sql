CREATE TABLE serial_numbers
(
    id                 UUID                  NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    serial             VARCHAR(40)           NOT NULL,
    stock_id           UUID,
    CONSTRAINT pk_serial_numbers PRIMARY KEY (id)
);

ALTER TABLE serial_numbers
    ADD CONSTRAINT uc_serial_numbers_serial UNIQUE (serial);

ALTER TABLE serial_numbers
    ADD CONSTRAINT FK_SERIAL_NUMBERS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE serial_numbers
    ADD CONSTRAINT FK_SERIAL_NUMBERS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE serial_numbers
    ADD CONSTRAINT FK_SERIAL_NUMBERS_ON_STOCK FOREIGN KEY (stock_id) REFERENCES stocks (id);