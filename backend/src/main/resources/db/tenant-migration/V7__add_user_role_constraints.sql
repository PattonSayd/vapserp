


ALTER TABLE users ADD CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles(id);
-- FK to roles for One-To-Many Role -> FieldPermission
ALTER TABLE field_permission
    ADD CONSTRAINT fk_field_permission_role FOREIGN KEY (role_id) REFERENCES roles(id);
