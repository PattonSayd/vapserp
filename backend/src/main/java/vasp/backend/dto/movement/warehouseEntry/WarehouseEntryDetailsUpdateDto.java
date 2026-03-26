package vasp.backend.dto.movement.warehouseEntry;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.NotNullIfPresent;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.*;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record WarehouseEntryDetailsUpdateDto(
        @Schema(type = "string", description = "current line ID", example = "000e4567-e89b-12d3-a456-426614174000")
        @NotEmptyOrNull
        JsonNullable<UUID> id,
        JsonNullable<Integer> lineNumber,
        @NotNullIfPresent
        JsonNullable<UUID> productId,
        @Schema(type = "UUID", name = "toWarehouseId", description = "destination warehouse id")
        @NotNullIfPresent
        JsonNullable<UUID> toWarehouseId,

        JsonNullable<BigDecimal> quantity,
        JsonNullable<UUID> stockUnitId,
        JsonNullable<BigDecimal> unitPrice,
        JsonNullable<BigDecimal> subTotal,
        JsonNullable<BigDecimal> netAmount,
        JsonNullable<UUID> batchId,
        JsonNullable<UUID> responsibilityCenterId,
        JsonNullable<UUID> projectId,
        JsonNullable<String> lineDescription,
        List<PartialColorCreateDto> colors,
        List<PartialSizeCreateDto> sizes,
        List<String> serialNumbers
) implements BaseMovementLineUpdateFields {

}
