package vasp.backend.dto.organization;

import vasp.backend.dto.appsettings.AppSettingsDto;
import vasp.backend.entities.Organization;

import java.time.Instant;
import java.util.UUID;

/**
 * DTO for organization (tenant) details
 */
public record OrganizationDto(
        UUID id,
        String name,
        String schemaName,
        String taxNumber,
        String address,
        String sector,
        String description,
        boolean active,
        String contactEmail,
        String contactPhone,
        boolean verified,
        Instant createdAt,
        Instant lastModifiedDate,
        AppSettingsDto parameters
) {
    public static OrganizationDto fromEntity(Organization tenant) {
        return new OrganizationDto(
                tenant.getId(),
                tenant.getName(),
                tenant.getSchemaName(),
                tenant.getTaxNumber(),
                tenant.getAddress(),
                tenant.getSector(),
                tenant.getDescription(),
                tenant.isActive(),
                tenant.getContactEmail(),
                tenant.getContactPhone(),
                tenant.isVerified(),
                tenant.getCreatedAt(),
                tenant.getLastModifiedDate(),
                null
        );
    }

    public static OrganizationDto fromEntityWithParams(Organization tenant, AppSettingsDto params) {
        return new OrganizationDto(
                tenant.getId(),
                tenant.getName(),
                tenant.getSchemaName(),
                tenant.getTaxNumber(),
                tenant.getAddress(),
                tenant.getSector(),
                tenant.getDescription(),
                tenant.isActive(),
                tenant.getContactEmail(),
                tenant.getContactPhone(),
                tenant.isVerified(),
                tenant.getCreatedAt(),
                tenant.getLastModifiedDate(),
                params
        );
    }
}
