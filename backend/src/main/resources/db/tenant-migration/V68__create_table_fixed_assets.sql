CREATE TABLE fixed_assets
(
    id                       UUID                        NOT NULL,
    deleted                  BOOLEAN DEFAULT FALSE       NOT NULL,
    deleted_by               UUID,
    created_by               UUID,
    created_date             TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date       TIMESTAMP WITHOUT TIME ZONE,
    modified_by              UUID,
    fxa_code                 VARCHAR(50)                 NOT NULL,
    fxa_name                 VARCHAR(100)                NOT NULL,
    fxa_description          VARCHAR(100),
    fxa_unit_id              UUID                        NOT NULL,
    assigned_department_id   UUID,
    fxa_assigned_employee_id UUID,
    main_group_id            UUID,
    sub_group_id             UUID,
    fxa_depreciation_rate    DOUBLE PRECISION            NOT NULL,
    accounting_group_id      UUID,
    CONSTRAINT pk_fixed_assets PRIMARY KEY (id)
);

ALTER TABLE fixed_assets
    ADD CONSTRAINT uc_fixed_assets_fxa_code UNIQUE (fxa_code);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_ACCOUNTINGGROUP FOREIGN KEY (accounting_group_id) REFERENCES fixed_assets_accounting_group (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_ASSIGNEDDEPARTMENT FOREIGN KEY (assigned_department_id) REFERENCES assigned_departments (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_FXA_ASSIGNED_EMPLOYEE FOREIGN KEY (fxa_assigned_employee_id) REFERENCES employees (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_FXA_UNIT FOREIGN KEY (fxa_unit_id) REFERENCES units (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_MAINGROUP FOREIGN KEY (main_group_id) REFERENCES fixed_assets_main_groups (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE fixed_assets
    ADD CONSTRAINT FK_FIXED_ASSETS_ON_SUBGROUP FOREIGN KEY (sub_group_id) REFERENCES fixed_assets_sub_group (id);