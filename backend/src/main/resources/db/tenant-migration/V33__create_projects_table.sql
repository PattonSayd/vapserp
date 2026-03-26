CREATE TABLE projects
(
    id                        UUID                        NOT NULL,
    deleted                   BOOLEAN                     NOT NULL,
    created_by                UUID,
    created_date              TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date        TIMESTAMP WITHOUT TIME ZONE,
    modified_by               UUID,
    name                      VARCHAR(255)                NOT NULL,
    customer_id               UUID,
    responsibility_center_id  UUID,
    area_id                   UUID,
    status                    SMALLINT,
    description               VARCHAR(250),
    estimated_duration       BIGINT,
    estimated_start_date     TIMESTAMP WITHOUT TIME ZONE,
    estimated_complete_date  TIMESTAMP WITHOUT TIME ZONE,
    start_date                TIMESTAMP WITHOUT TIME ZONE,
    complete_date             TIMESTAMP WITHOUT TIME ZONE,
    reason_for_start_delay    VARCHAR(255),
    reason_for_complete_delay VARCHAR(255),
    deleted_by UUID,
    CONSTRAINT pk_projects PRIMARY KEY (id)
);

ALTER TABLE projects
    ADD CONSTRAINT uc_projects_name UNIQUE (name);

CREATE INDEX idx_project_name ON projects (name);

ALTER TABLE projects
    ADD CONSTRAINT FK_PROJECTS_ON_AREA FOREIGN KEY (area_id) REFERENCES areas (id);

ALTER TABLE projects
    ADD CONSTRAINT FK_PROJECTS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE projects
    ADD CONSTRAINT FK_PROJECTS_ON_CUSTOMER FOREIGN KEY (customer_id) REFERENCES customers (id);

ALTER TABLE projects
    ADD CONSTRAINT FK_PROJECTS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE projects
    ADD CONSTRAINT FK_PROJECTS_ON_RESPONSIBILITY_CENTER FOREIGN KEY (responsibility_center_id) REFERENCES responsibility_centers (id);