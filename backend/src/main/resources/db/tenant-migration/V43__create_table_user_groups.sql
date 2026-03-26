CREATE TABLE user_groups
(
    id   UUID        NOT NULL,
    name VARCHAR(50) NOT NULL,
    CONSTRAINT pk_user_groups PRIMARY KEY (id)
);

ALTER TABLE user_groups
    ADD CONSTRAINT uc_b629a862e7353c5b4bbfd407b UNIQUE (name);

ALTER TABLE users
    ADD CONSTRAINT FK_USERS_ON_GROUP FOREIGN KEY (group_id) REFERENCES user_groups (id);