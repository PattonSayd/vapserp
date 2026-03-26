package vasp.backend.dto.purchasing.fixedAsset;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.FixedAsset;

import java.util.UUID;

public record FixedAssetDto(
        UUID id,
        String code,
        String name,
        String description,
        NamedRef unit,
        NamedRef assignedDepartment,
        NamedRef assignedEmployee,
        NamedRef mainGroup,
        NamedRef subGroup,
        Double depreciationRate,
        NamedRef accountingGroup,
        AuditableDtoImpl auditable
) {

    public static FixedAssetDto fromEntity(FixedAsset entity) {
        return new FixedAssetDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getDescription(),
                entity.getUnit() != null ? new NamedRef(entity.getUnit().getId(), entity.getUnit().getCode()) : null,
                entity.getAssignedDepartment() != null ? new NamedRef(entity.getAssignedDepartment().getId(), entity.getAssignedDepartment().getName()) : null,
                entity.getAssignedEmployee() != null ? new NamedRef(entity.getAssignedEmployee().getId(), entity.getAssignedEmployee().getName()) : null,
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(), entity.getMainGroup().getName()) : null,
                entity.getSubGroup() != null ? new NamedRef(entity.getSubGroup().getId(), entity.getSubGroup().getName()) : null,
                entity.getDepreciationRate(),
                entity.getAccountingGroup() != null ? new NamedRef(entity.getAccountingGroup().getId(), entity.getAccountingGroup().getName()) : null,
                AuditableMapper.fromEntity(entity)
        );
    }
}
