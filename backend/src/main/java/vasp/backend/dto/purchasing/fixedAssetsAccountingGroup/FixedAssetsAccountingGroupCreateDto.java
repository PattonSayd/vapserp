package vasp.backend.dto.purchasing.fixedAssetsAccountingGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.purchasing.FixedAssetsAccountingGroup;

import java.util.UUID;

public record FixedAssetsAccountingGroupCreateDto(
        @NotEmptyOrNull String name,
        @NotEmptyOrNull UUID fixedAssetAccountId,
        @NotEmptyOrNull UUID depreciationExpenseAccountId,
        @NotEmptyOrNull UUID salesProfitAccountId
) {

    public static FixedAssetsAccountingGroup toEntity(UUID id, FixedAssetsAccountingGroupCreateDto dto,
                                                      AccountingAccount fixedAssetAccount,
                                                      AccountingAccount depreciationExpenseAccount,
                                                      AccountingAccount salesProfitAccount) {
        FixedAssetsAccountingGroup entity = new FixedAssetsAccountingGroup();
        entity.setId(id);
        entity.setName(dto.name());
        entity.setFixedAssetAccount(fixedAssetAccount);
        entity.setDepreciationExpenseAccount(depreciationExpenseAccount);
        entity.setSalesProfitAccount(salesProfitAccount);
        return entity;
    }

    public static FixedAssetsAccountingGroupCreateDto fromEntity(FixedAssetsAccountingGroup entity) {
        return new FixedAssetsAccountingGroupCreateDto(
                entity.getName(),
                entity.getFixedAssetAccount() != null ? entity.getFixedAssetAccount().getId() : null,
                entity.getDepreciationExpenseAccount() != null ? entity.getDepreciationExpenseAccount().getId() : null,
                entity.getSalesProfitAccount() != null ? entity.getSalesProfitAccount().getId() : null
        );
    }
}

