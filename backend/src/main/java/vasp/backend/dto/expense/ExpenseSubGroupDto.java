package vasp.backend.dto.expense;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.ExpenseSubGroup;

import java.util.UUID;

public record ExpenseSubGroupDto(UUID id,
                                 String name,
                                 NamedRef mainGroup,
                                 AuditableDtoImpl auditable) {

    public static ExpenseSubGroupDto fromEntity(ExpenseSubGroup entity) {
        return new ExpenseSubGroupDto(entity.getId(),
                entity.getName(),
                entity.getExpenseMainGroup() != null ? new NamedRef(entity.getExpenseMainGroup().getId(),entity.getExpenseMainGroup().getName()) : null,
                AuditableMapper.fromEntity(entity));
    }
}
