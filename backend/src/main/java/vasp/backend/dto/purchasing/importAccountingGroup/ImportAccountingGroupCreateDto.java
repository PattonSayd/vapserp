package vasp.backend.dto.purchasing.importAccountingGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.AccountingAccount;
import vasp.backend.entities.purchasing.ImportAccountingGroup;

import java.util.UUID;

public record ImportAccountingGroupCreateDto(
        @NotEmptyOrNull String name,
        @NotEmptyOrNull UUID freightExpenseId,
        @NotEmptyOrNull UUID insuranceExpenseId,
        @NotEmptyOrNull UUID customsExpenseId,
        @NotEmptyOrNull UUID bankExpenseId,
        @NotEmptyOrNull UUID otherExpense1Id,
        @NotEmptyOrNull UUID otherExpense2Id,
        @NotEmptyOrNull UUID otherExpense3Id,
        @NotEmptyOrNull UUID otherExpense4Id,
        @NotEmptyOrNull UUID otherExpense5Id
) {

    public static ImportAccountingGroup toEntity(UUID id, ImportAccountingGroupCreateDto dto,
                                                 AccountingAccount freightExpense,
                                                 AccountingAccount insuranceExpense,
                                                 AccountingAccount customsExpense,
                                                 AccountingAccount bankExpense,
                                                 AccountingAccount otherExpense1,
                                                 AccountingAccount otherExpense2,
                                                 AccountingAccount otherExpense3,
                                                 AccountingAccount otherExpense4,
                                                 AccountingAccount otherExpense5) {
        ImportAccountingGroup entity = new ImportAccountingGroup();
        entity.setId(id);
        entity.setName(dto.name());
        entity.setFreightExpense(freightExpense);
        entity.setInsuranceExpense(insuranceExpense);
        entity.setCustomsExpense(customsExpense);
        entity.setBankExpense(bankExpense);
        entity.setOtherExpense1(otherExpense1);
        entity.setOtherExpense2(otherExpense2);
        entity.setOtherExpense3(otherExpense3);
        entity.setOtherExpense4(otherExpense4);
        entity.setOtherExpense5(otherExpense5);
        return entity;
    }

    public static ImportAccountingGroupCreateDto fromEntity(ImportAccountingGroup entity) {
        return new ImportAccountingGroupCreateDto(
                entity.getName(),
                entity.getFreightExpense() != null ? entity.getFreightExpense().getId() : null,
                entity.getInsuranceExpense() != null ? entity.getInsuranceExpense().getId() : null,
                entity.getCustomsExpense() != null ? entity.getCustomsExpense().getId() : null,
                entity.getBankExpense() != null ? entity.getBankExpense().getId() : null,
                entity.getOtherExpense1() != null ? entity.getOtherExpense1().getId() : null,
                entity.getOtherExpense2() != null ? entity.getOtherExpense2().getId() : null,
                entity.getOtherExpense3() != null ? entity.getOtherExpense3().getId() : null,
                entity.getOtherExpense4() != null ? entity.getOtherExpense4().getId() : null,
                entity.getOtherExpense5() != null ? entity.getOtherExpense5().getId() : null
        );
    }
}
