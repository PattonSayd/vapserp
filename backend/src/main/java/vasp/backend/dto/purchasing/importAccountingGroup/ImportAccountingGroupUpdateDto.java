package vasp.backend.dto.purchasing.importAccountingGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record ImportAccountingGroupUpdateDto(
        @Schema(type = "String", description = "name") JsonNullable<String> name,
        @Schema(type = "UUID", description = "freightExpenseId") JsonNullable<UUID> freightExpenseId,
        @Schema(type = "UUID", description = "insuranceExpenseId") JsonNullable<UUID> insuranceExpenseId,
        @Schema(type = "UUID", description = "customsExpenseId") JsonNullable<UUID> customsExpenseId,
        @Schema(type = "UUID", description = "bankExpenseId") JsonNullable<UUID> bankExpenseId,
        @Schema(type = "UUID", description = "otherExpense1Id") JsonNullable<UUID> otherExpense1Id,
        @Schema(type = "UUID", description = "otherExpense2Id") JsonNullable<UUID> otherExpense2Id,
        @Schema(type = "UUID", description = "otherExpense3Id") JsonNullable<UUID> otherExpense3Id,
        @Schema(type = "UUID", description = "otherExpense4Id") JsonNullable<UUID> otherExpense4Id,
        @Schema(type = "UUID", description = "otherExpense5Id") JsonNullable<UUID> otherExpense5Id
) {

}
