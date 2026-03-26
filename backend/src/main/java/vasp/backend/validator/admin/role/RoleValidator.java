package vasp.backend.validator.admin.role;

import vasp.backend.dto.common.SingleStringRequestDTo;

public interface RoleValidator {
    void validate(SingleStringRequestDTo incoming);
}
