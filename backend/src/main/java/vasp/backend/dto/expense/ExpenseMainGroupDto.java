package vasp.backend.dto.expense;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.ExpenseMainGroup;

import java.util.UUID;

public record ExpenseMainGroupDto(UUID id,
                                  String name,
                                  AuditableDtoImpl auditable) {

    public static ExpenseMainGroupDto fromEntity(ExpenseMainGroup entity) {
        return new ExpenseMainGroupDto(entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity));
    }
}
