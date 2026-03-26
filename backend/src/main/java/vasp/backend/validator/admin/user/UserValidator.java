package vasp.backend.validator.admin.user;

import vasp.backend.dto.security.user.UserCreateDto;

public interface UserValidator {
    void validate(UserCreateDto incoming);
}
