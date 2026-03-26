package vasp.backend.dto.organization;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Size;

/**
 * DTO for updating organization information
 */
public record OrganizationUpdateDto(
        String address,
        String sector,
        @Size(max = 255, message = "Description must not exceed 255 characters")
        String description,

        @Email(message = "Email must be valid")
        String contactEmail,

        @Size(max = 20, message = "Phone number must not exceed 20 characters")
        String contactPhone,

        Boolean active
) {
}
