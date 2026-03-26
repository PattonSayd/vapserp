package vasp.backend.dto.expense;

import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.UUID;

@Builder
public record ExpenseCreateDto(
                               @NotEmptyOrNull String code,
                               @NotEmptyOrNull String name,
                               String foreignName,
                               String taxCode,
                               UUID mainGroupId,
                               UUID subGroupId,
                               @NotNull
                               UUID unitId,
                               UUID taxId,
                               UUID accountId) {

}
