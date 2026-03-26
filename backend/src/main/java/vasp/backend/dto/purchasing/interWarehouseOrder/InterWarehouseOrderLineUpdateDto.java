package vasp.backend.dto.purchasing.interWarehouseOrder;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;

import java.util.List;
import java.util.UUID;

public record InterWarehouseOrderLineUpdateDto(
        JsonNullable<UUID> id,

        @Schema(type = "Integer", description = "Line Number")
        JsonNullable<Integer> lineNo,

        @Schema(type = "UUID", description = "Product")
        JsonNullable<UUID> productId,

        @Schema(type = "Number", description = "Quantity")
        JsonNullable<Double> quantity,

        @Schema(type = "UUID", description = "Unit")
        JsonNullable<UUID> unitId,

        @Schema(type = "Number", description = "Unit Price")
        JsonNullable<Double> unitPrice,

        @Schema(type = "Number", description = "Amount")
        JsonNullable<Double> amount,

        @Schema(type = "Number", description = "Delivered Quantity")
        JsonNullable<Double> deliveredQuantity,

        @Schema(type = "String", description = "Description")
        JsonNullable<String> description,

        @Schema(type = "UUID", description = "Purchase Request")
        JsonNullable<UUID> purchaseRequestId,

        @Schema(type = "Boolean", description = "Is Closed")
        JsonNullable<Boolean> isClosed,

        @Schema(type = "UUID", description = "Closing Reason")
        JsonNullable<UUID> closingReasonId,

        @Schema(type = "UUID", description = "Project")
        JsonNullable<UUID> projectId,

        @Schema(type = "UUID", description = "Responsibility Center")
        JsonNullable<UUID> responsibilityCenterId,

        @Schema(type = "array", description = "colors", implementation = PartialColorCreateDto.class)
        List<PartialColorCreateDto> colors,
        @Schema(type = "array", description = "sizes", implementation = PartialSizeCreateDto.class)
        List<PartialSizeCreateDto> sizes
) {
}
