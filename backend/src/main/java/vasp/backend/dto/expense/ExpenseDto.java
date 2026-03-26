package vasp.backend.dto.expense;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.Expense;

import java.util.UUID;

public record ExpenseDto(UUID id,
                         String code,
                         String name,
                         String taxCode,
                         String foreignName,
                         NamedRef mainGroup,
                         NamedRef subGroup,
                         NamedRef unit,
                         NamedRef tax,
                         NamedRef account,
                         AuditableDtoImpl auditable) {

    public static ExpenseDto fromEntity(Expense entity) {
        return new ExpenseDto(entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getTaxCode(),
                entity.getForeignName(),
                entity.getExpenseMainGroup() != null ? new NamedRef(entity.getExpenseMainGroup().getId(), entity.getExpenseMainGroup().getName()) : null,
                entity.getExpenseSubGroup() != null ? new NamedRef(entity.getExpenseSubGroup().getId(), entity.getExpenseSubGroup().getName()) : null,
                entity.getUnit() != null ? new NamedRef(entity.getUnit().getId(), entity.getUnit().getCode()) : null,
                entity.getTax() != null ? new NamedRef(entity.getTax().getId(), entity.getTax().getName()) : null,
                entity.getAccountingAccount() != null ? new NamedRef(entity.getAccountingAccount().getId(), entity.getAccountingAccount().getName()) : null,
                AuditableMapper.fromEntity(entity));
    }
}
