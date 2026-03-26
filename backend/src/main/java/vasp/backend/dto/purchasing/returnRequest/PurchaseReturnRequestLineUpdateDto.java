package vasp.backend.dto.purchasing.returnRequest;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;

import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestLineUpdateDto(
        JsonNullable<UUID> id,
        @Schema(type = "UUID", description = "Product")
        JsonNullable<UUID> productId,

        @Schema(type = "Number", description = "Quantity")
        JsonNullable<Double> quantity,

        @Schema(type = "UUID", description = "Unit")
        JsonNullable<UUID> unitId,

        @Schema(type = "Number", description = "Unit Price")
        JsonNullable<Double> unitPrice,

        @Schema(type = "Number", description = "Sub Total")
        JsonNullable<Double> subTotal,

        @Schema(type = "Number", description = "Discount Amount")
        JsonNullable<Double> discountAmount,

        @Schema(type = "Number", description = "Expense Amount")
        JsonNullable<Double> expenseAmount,

        @Schema(type = "Number", description = "Total Amount")
        JsonNullable<Double> total,

        @Schema(type = "UUID", description = "Price Type")
        JsonNullable<UUID> priceTypeId,

        @Schema(type = "Number", description = "Returned Quantity")
        JsonNullable<Double> returnedQuantity,

        @Schema(type = "String", description = "Description")
        JsonNullable<String> description,

        @Schema(type = "UUID", description = "Currency")
        JsonNullable<UUID> currencyId,

        @Schema(type = "Number", description = "Exchange Rate")
        JsonNullable<Double> exchangeRate,

        @Schema(type = "UUID", description = "Responsibility Center")
        JsonNullable<UUID> responsibilityCenterId,

        @Schema(type = "UUID", description = "Project")
        JsonNullable<UUID> projectId,

        @Schema(type = "UUID", description = "Batch")
        JsonNullable<UUID> batchId,

        @Schema(type = "UUID", description = "Responsible Person")
        JsonNullable<UUID> responsiblePersonId,

        @Schema(type = "UUID", description = "Approver User")
        JsonNullable<UUID> approverUserId,

        @Schema(type = "Boolean", description = "Is Closed Flag")
        JsonNullable<Boolean> isClosedFlag,

        @Schema(type = "UUID", description = "Closing Reason")
        JsonNullable<UUID> closingReasonId,
        @Schema(type = "array", description = "colors", implementation = PartialColorCreateDto.class)
        List<PartialColorCreateDto> colors,
        @Schema(type = "array", description = "sizes", implementation = PartialSizeCreateDto.class)
        List<PartialSizeCreateDto> sizes
) {
}
