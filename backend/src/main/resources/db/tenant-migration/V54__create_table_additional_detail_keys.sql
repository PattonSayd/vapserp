CREATE TABLE additional_detail_keys
(
    id       UUID        NOT NULL,
    key_name VARCHAR(50) NOT NULL,
    CONSTRAINT pk_additional_detail_keys PRIMARY KEY (id)
);

ALTER TABLE additional_detail_keys
    ADD CONSTRAINT uk_additional_detail_key_name UNIQUE (key_name);