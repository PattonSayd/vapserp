CREATE TABLE services
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by         UUID,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    code               VARCHAR(50)                 NOT NULL,
    name               VARCHAR(100)                NOT NULL,
    exp_foreign_name   VARCHAR(100)               ,
    sit_foreign_name   VARCHAR(200),
    sit_tax_code       VARCHAR(100),
    sit_tax_id         UUID,
    sit_main_group_id  UUID,
    sit_sub_group_id   UUID,
    sit_unit_id        UUID                        NOT NULL,
    sit_sit_acc_id     UUID ,
    sit_is_disabled    BOOLEAN DEFAULT FALSE       NOT NULL,
    CONSTRAINT pk_services PRIMARY KEY (id)
);

ALTER TABLE services
    ADD CONSTRAINT uc_services_code UNIQUE (code);

CREATE INDEX idx_service_name ON services (name);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_SIT_MAIN_GROUP FOREIGN KEY (sit_main_group_id) REFERENCES service_main_groups (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_SIT_SIT_ACC FOREIGN KEY (sit_sit_acc_id) REFERENCES accounting_accounts (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_SIT_SUB_GROUP FOREIGN KEY (sit_sub_group_id) REFERENCES service_sub_groups (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_SIT_TAX FOREIGN KEY (sit_tax_id) REFERENCES taxes (id);

ALTER TABLE services
    ADD CONSTRAINT FK_SERVICES_ON_SIT_UNIT FOREIGN KEY (sit_unit_id) REFERENCES units (id);