package vasp.backend.dto.organization;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;

/**
 * DTO for creating a new organization (tenant)
 * Includes admin user information for initial setup
 */
public record OrganizationCreateDto(
        @NotBlank(message = "Company name is required")
        @Size(min = 2, max = 100, message = "Company name must be between 2 and 100 characters")
        String companyName,

        @Size(max = 20, message = "Tax number must not exceed 20 characters")
        String taxNumber,

        @Size(max = 500, message = "Address must not exceed 500 characters")
        String address,

        @Size(max = 100, message = "Sector must not exceed 100 characters")
        String sector,

        @NotBlank(message = "Email is required")
        @Email(message = "Email must be valid")
        String email,

        @Size(max = 20, message = "Phone number must not exceed 20 characters")
        String phoneNumber,

        // Admin user information
        @NotBlank(message = "Admin full name is required")
        @Size(min = 2, max = 100, message = "Full name must be between 2 and 100 characters")
        String adminFullName,

        @NotBlank(message = "Admin password is required")
        @Size(min = 6, max = 100, message = "Password must be between 6 and 100 characters")
        String adminPassword,

        @Size(max = 20, message = "Admin phone number must not exceed 20 characters")
        String adminPhoneNumber,

        @Valid
        AppSettingsCreateDto parameters
) {
    /**
     * Generates a schema name from company name
     * Converts to lowercase, replaces spaces and special chars with underscore
     */
    public String generateSchemaName() {
        return companyName.toLowerCase()
                .replaceAll("[^a-z0-9]", "_")
                .replaceAll("_{2,}", "_")
                .replaceAll("^_|_$", "");
    }

    /**
     * Generates a username from company name
     */
    public String generateAdminUsername() {
        String cleaned = companyName.toLowerCase()
                .replaceAll("[^a-z0-9]", "");

        // If cleaned string is empty, use a default
        if (cleaned.isEmpty()) {
            cleaned = "org";
        }

        // Take first 20 characters (or less if shorter)
        String username = cleaned.substring(0, Math.min(20, cleaned.length()));
        return username + "_admin";
    }
}
