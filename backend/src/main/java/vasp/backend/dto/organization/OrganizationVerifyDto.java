package vasp.backend.dto.organization;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record OrganizationVerifyDto(
        @NotNull
        UUID id,
        @Email(message = "Must be a valid email address")
        String email,
        String otp
) {
}
