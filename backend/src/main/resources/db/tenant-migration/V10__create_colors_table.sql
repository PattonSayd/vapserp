
--COLORS
CREATE TABLE colors
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(50) UNIQUE ,
    hex_code           VARCHAR(8),
    deleted_by UUID,
    CONSTRAINT pk_colors PRIMARY KEY (id)
);

ALTER TABLE colors
    ADD CONSTRAINT FK_COLORS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE colors
    ADD CONSTRAINT FK_COLORS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);


--COLOR_GROUPS TABLE

CREATE TABLE color_groups
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    name               VARCHAR(50) UNIQUE ,
    deleted_by        UUID,
    CONSTRAINT pk_color_groups PRIMARY KEY (id)
);

ALTER TABLE color_groups
    ADD CONSTRAINT FK_COLOR_GROUPS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE color_groups
    ADD CONSTRAINT FK_COLOR_GROUPS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);


--COLOR_GROUP_DETAILS TABLE
CREATE TABLE color_group_details
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    modified_by        UUID,
    color_group_id     UUID NOT NULL,
    color_id           UUID NOT NULL,
    deleted_by        UUID,
    CONSTRAINT pk_color_group_details PRIMARY KEY (id)
);

ALTER TABLE color_group_details
    ADD CONSTRAINT uk_color_group_color UNIQUE (color_group_id, color_id);

ALTER TABLE color_group_details
    ADD CONSTRAINT FK_COLOR_GROUP_DETAILS_ON_COLOR FOREIGN KEY (color_id) REFERENCES colors (id);

ALTER TABLE color_group_details
    ADD CONSTRAINT FK_COLOR_GROUP_DETAILS_ON_COLOR_GROUP FOREIGN KEY (color_group_id) REFERENCES color_groups (id);

ALTER TABLE color_group_details
    ADD CONSTRAINT FK_COLOR_GROUP_DETAILS_ON_CREATED_BY FOREIGN KEY (created_by) REFERENCES users (id);

ALTER TABLE color_group_details
    ADD CONSTRAINT FK_COLOR_GROUP_DETAILS_ON_MODIFIED_BY FOREIGN KEY (modified_by) REFERENCES users (id);


