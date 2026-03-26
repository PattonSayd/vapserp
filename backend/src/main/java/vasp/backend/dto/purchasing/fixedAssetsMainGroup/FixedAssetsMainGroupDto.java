package vasp.backend.dto.purchasing.fixedAssetsMainGroup;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;

import java.util.UUID;

public record FixedAssetsMainGroupDto(
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {

    public static FixedAssetsMainGroupDto fromEntity(FixedAssetsMainGroup entity) {
        return new FixedAssetsMainGroupDto(
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }
}

