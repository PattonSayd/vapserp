CREATE TABLE users
(
    id                       UUID         NOT NULL,
    doc_prefix               VARCHAR(4)  ,
    username                 VARCHAR(50)  NOT NULL,
    password                 VARCHAR(255) NOT NULL,
    email                    VARCHAR(100),
    full_name                VARCHAR(100),
    active                   BOOLEAN      NOT NULL,
    role_id                  UUID         NOT NULL,
    group_id                 UUID,
    warehouse_id             UUID,
    bank_account_id         UUID,
    cash_account_id          UUID,
    project_id               UUID,
    customer_id              UUID,
    supplier_id              UUID,
    responsibility_center_id UUID,
    CONSTRAINT pk_users PRIMARY KEY (id)
);

