package vasp.backend.dto.purchasing.importDocument;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.enums.purchasing.ExpenseDistributionCriteria;

import java.util.UUID;

public record ImportDocumentUpdateDto(
        @Schema(type = "String", description = "Document Code")
        JsonNullable<String> code,

        @Schema(type = "String", description = "Document Name")
        JsonNullable<String> name,

        @Schema(type = "String", description = "Document Description")
        JsonNullable<String> description,

        @Schema(type = "UUID", description = "Customer")
        JsonNullable<UUID> customerId,

        @Schema(type = "UUID", description = "Departure Country")
        JsonNullable<UUID> departureCountryId,

        @Schema(type = "UUID", description = "Custom")
        JsonNullable<UUID> customId,

        @Schema(type = "UUID", description = "Accounting Group")
        JsonNullable<UUID> accountingGroupId,

        @Schema(type = "enum", description = "Expense Distribution Criteria", allowableValues = {"MARKET_VALUE", "VOLUME", "WEIGHT"})
        JsonNullable<ExpenseDistributionCriteria> expenseDistributionCriteria
) {

}
