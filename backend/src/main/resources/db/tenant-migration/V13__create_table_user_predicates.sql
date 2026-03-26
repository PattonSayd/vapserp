CREATE TABLE user_predicates
(
    id                 UUID                        NOT NULL,
    deleted            BOOLEAN                     NOT NULL,
    created_by         UUID,
    created_date       TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    last_modified_date TIMESTAMP WITHOUT TIME ZONE,
    module_document_id UUID,
    user_id            UUID,
    field              VARCHAR(255),
    filter_condition   VARCHAR(255),
    value              VARCHAR(255),
    CONSTRAINT pk_user_predicates PRIMARY KEY (id)
);

ALTER TABLE user_predicates
    ADD CONSTRAINT FK_USER_PREDICATES_ON_MODULE_DOCUMENT FOREIGN KEY (module_document_id) REFERENCES module_documents (id);

ALTER TABLE user_predicates
    ADD CONSTRAINT FK_USER_PREDICATES_ON_USER FOREIGN KEY (user_id) REFERENCES users (id);

