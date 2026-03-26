package vasp.backend.dto.purchasing.importAccountingGroup;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.ImportAccountingGroup;

import java.util.UUID;

public record ImportAccountingGroupDto(
        UUID id,
        String name,
        NamedRef freightExpense,
        NamedRef insuranceExpense,
        NamedRef customsExpense,
        NamedRef bankExpense,
        NamedRef otherExpense1,
        NamedRef otherExpense2,
        NamedRef otherExpense3,
        NamedRef otherExpense4,
        NamedRef otherExpense5,
        AuditableDtoImpl auditable
) {

    public static ImportAccountingGroupDto fromEntity(ImportAccountingGroup entity) {
        return new ImportAccountingGroupDto(
                entity.getId(),
                entity.getName(),
                entity.getFreightExpense() != null ? new NamedRef(entity.getFreightExpense().getId(), entity.getFreightExpense().getName()) : null,
                entity.getInsuranceExpense() != null ? new NamedRef(entity.getInsuranceExpense().getId(), entity.getInsuranceExpense().getName()) : null,
                entity.getCustomsExpense() != null ? new NamedRef(entity.getCustomsExpense().getId(), entity.getCustomsExpense().getName()) : null,
                entity.getBankExpense() != null ? new NamedRef(entity.getBankExpense().getId(), entity.getBankExpense().getName()) : null,
                entity.getOtherExpense1() != null ? new NamedRef(entity.getOtherExpense1().getId(), entity.getOtherExpense1().getName()) : null,
                entity.getOtherExpense2() != null ? new NamedRef(entity.getOtherExpense2().getId(), entity.getOtherExpense2().getName()) : null,
                entity.getOtherExpense3() != null ? new NamedRef(entity.getOtherExpense3().getId(), entity.getOtherExpense3().getName()) : null,
                entity.getOtherExpense4() != null ? new NamedRef(entity.getOtherExpense4().getId(), entity.getOtherExpense4().getName()) : null,
                entity.getOtherExpense5() != null ? new NamedRef(entity.getOtherExpense5().getId(), entity.getOtherExpense5().getName()) : null,
                AuditableMapper.fromEntity(entity)
        );
    }
}

