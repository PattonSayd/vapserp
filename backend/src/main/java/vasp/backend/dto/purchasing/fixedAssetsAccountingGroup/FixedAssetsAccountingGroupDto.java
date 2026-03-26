package vasp.backend.dto.purchasing.fixedAssetsAccountingGroup;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.FixedAssetsAccountingGroup;

import java.util.UUID;

public record FixedAssetsAccountingGroupDto(
        UUID id,
        String name,
        NamedRef fixedAssetAccount,
        NamedRef depreciationExpenseAccount,
        NamedRef salesProfitAccount,
        AuditableDtoImpl auditable
) {

    public static FixedAssetsAccountingGroupDto fromEntity(FixedAssetsAccountingGroup entity) {
        return new FixedAssetsAccountingGroupDto(
                entity.getId(),
                entity.getName(),
                entity.getFixedAssetAccount() != null ? new NamedRef(entity.getFixedAssetAccount().getId(), entity.getFixedAssetAccount().getName()) : null,
                entity.getDepreciationExpenseAccount() != null ? new NamedRef(entity.getDepreciationExpenseAccount().getId(), entity.getDepreciationExpenseAccount().getName()) : null,
                entity.getSalesProfitAccount() != null ? new NamedRef(entity.getSalesProfitAccount().getId(), entity.getSalesProfitAccount().getName()) : null,
                AuditableMapper.fromEntity(entity)
        );
    }
}
