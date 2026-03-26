package vasp.backend.dto.purchasing.fixedAssetsAccountingGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record FixedAssetsAccountingGroupUpdateDto(
        @Schema(type = "String", description = "name") JsonNullable<String> name,
        @Schema(type = "UUID", description = "fixedAssetAccountId") JsonNullable<UUID> fixedAssetAccountId,
        @Schema(type = "UUID", description = "depreciationExpenseAccountId") JsonNullable<UUID> depreciationExpenseAccountId,
        @Schema(type = "UUID", description = "salesProfitAccountId") JsonNullable<UUID> salesProfitAccountId
) {

}
