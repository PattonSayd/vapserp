CREATE TABLE IF NOT EXISTS roles
(
    id                 UUID                        NOT NULL DEFAULT gen_random_uuid(),
    name               VARCHAR(50)                 NOT NULL,
    CONSTRAINT pk_roles PRIMARY KEY (id),
    CONSTRAINT uc_roles_name UNIQUE (name)
);
