CREATE TABLE sizes
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(50) UNIQUE,
    deleted_by UUID,
    CONSTRAINT pk_sizes PRIMARY KEY (id)
);

ALTER TABLE sizes
    ADD CONSTRAINT FK_SIZES_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE sizes
    ADD CONSTRAINT FK_SIZES_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);


--SIZE GROUPS
CREATE TABLE size_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(50) UNIQUE,
    deleted_by        UUID,
    CONSTRAINT pk_size_groups PRIMARY KEY (id)
);

ALTER TABLE size_groups
    ADD CONSTRAINT FK_SIZE_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE size_groups
    ADD CONSTRAINT FK_SIZE_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

--SIZE GROUPS DETAILS

CREATE TABLE size_group_details
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    size_group_id      UUID NOT NULL,
    size_id            UUID NOT NULL,
    deleted_by        UUID,
    CONSTRAINT pk_size_group_details PRIMARY KEY (id)
);

ALTER TABLE size_group_details
    ADD CONSTRAINT uk_size_group_color UNIQUE (size_group_id, size_id);

ALTER TABLE size_group_details
    ADD CONSTRAINT FK_SIZE_GROUP_DETAILS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE size_group_details
    ADD CONSTRAINT FK_SIZE_GROUP_DETAILS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);

ALTER TABLE size_group_details
    ADD CONSTRAINT FK_SIZE_GROUP_DETAILS_ON_SIZE FOREIGN KEY (size_id) REFERENCES sizes (id);

ALTER TABLE size_group_details
    ADD CONSTRAINT FK_SIZE_GROUP_DETAILS_ON_SIZE_GROUP FOREIGN KEY (size_group_id) REFERENCES size_groups (id);

