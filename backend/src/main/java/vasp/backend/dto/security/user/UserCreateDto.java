package vasp.backend.dto.security.user;

import jakarta.validation.constraints.Email;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.User;

import java.util.UUID;

public record UserCreateDto(@Length(max = 4, message = "Document Prefix must not exceed 4 characters")
                            String docPrefix,
                            @NotEmptyOrNull String username,
                            @NotEmptyOrNull String fullName,
                            @NotEmptyOrNull String rawPassword,
                            @Email(message = "Email must be valid")
                            String email,
                            UUID defaultWarehouseId,
                            UUID defaultResponsibilityCenterId,
                            UUID defaultCashAccountId,
                            UUID defaultBankId,
                            UUID defaultCustomerId,
                            UUID defaultProjectId,
                            UUID defaultEmployeeId,
                            UUID defaultSupplierId,
                            UUID userGroupId,
                            @NotEmptyOrNull
                            UUID roleId,
                            Boolean isActive,
                            Integer usageType) {


    public static User toEntity(UserCreateDto dto) {
        User user = new User();
        user.setUsername(dto.username());
        user.setFullName(dto.fullName());
        user.setEmail(dto.email());
        return user;
    }

}
