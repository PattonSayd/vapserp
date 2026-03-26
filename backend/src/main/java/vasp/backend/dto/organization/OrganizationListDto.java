package vasp.backend.dto.organization;

import vasp.backend.entities.Organization;

import java.time.Instant;
import java.util.UUID;

/**
 * DTO for organization list view
 */
public record OrganizationListDto(
        UUID id,
        String name,
        String schemaName,
        String taxNumber,
        String address,
        String sector,
        boolean active,
        String contactEmail,
        String contactPhone,
        Instant createdAt
) {
    public static OrganizationListDto fromEntity(Organization tenant) {
        return new OrganizationListDto(
                tenant.getId(),
                tenant.getName(),
                tenant.getSchemaName(),
                tenant.getTaxNumber(),
                tenant.getAddress(),
                tenant.getSector(),
                tenant.isActive(),
                tenant.getContactEmail(),
                tenant.getContactPhone(),
                tenant.getCreatedAt()
        );
    }
}
