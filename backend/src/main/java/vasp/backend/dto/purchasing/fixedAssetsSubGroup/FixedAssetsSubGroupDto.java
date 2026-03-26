package vasp.backend.dto.purchasing.fixedAssetsSubGroup;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.FixedAssetsSubGroup;

import java.util.UUID;

public record FixedAssetsSubGroupDto(
        UUID id,
        NamedRef mainGroup,
        String name,
        AuditableDtoImpl auditable
) {

    public static FixedAssetsSubGroupDto fromEntity(FixedAssetsSubGroup entity) {
        return new FixedAssetsSubGroupDto(
                entity.getId(),
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(), entity.getMainGroup().getName()) : null,
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }
}

