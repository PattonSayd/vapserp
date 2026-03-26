package vasp.backend.dto.expense;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.ExpenseSubGroup;

import java.util.UUID;

public record ExpenseSubGroupCreateDto(@NotEmptyOrNull
                                       String name,
                                       @NotNull
                                       UUID mainGroupId) {

    public static ExpenseSubGroup toEntity(ExpenseSubGroupCreateDto dto) {
       ExpenseSubGroup subGroup = new ExpenseSubGroup();
       subGroup.setName(dto.name());
       return subGroup;
    }
}
