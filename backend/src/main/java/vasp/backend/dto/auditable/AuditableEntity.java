package vasp.backend.dto.auditable;

import vasp.backend.entities.User;


public interface AuditableEntity {
    Boolean deleted();
    User getCreatedBy();
}
