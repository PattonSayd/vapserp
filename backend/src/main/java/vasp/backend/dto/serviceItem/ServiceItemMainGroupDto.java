package vasp.backend.dto.serviceItem;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.productService.ServiceItemMainGroup;

import java.util.UUID;

public record ServiceItemMainGroupDto(
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {
    public static ServiceItemMainGroupDto fromEntity(ServiceItemMainGroup entity) {
        return new ServiceItemMainGroupDto(
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public ServiceItemMainGroup toEntity() {
        ServiceItemMainGroup mg = new ServiceItemMainGroup();
        mg.setId(this.id());
        mg.setName(this.name());
        return mg;
    }
}
