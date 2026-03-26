package vasp.backend.dto.purchasing.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseRequestDetailsUpdateDto(
        @Schema(type = "string", description = "current line ID",example = "000e4567-e89b-12d3-a456-426614174000")
        @NotEmptyOrNull
        JsonNullable<UUID> id,
        @Schema(type = "string", format = "date", description = "Delivery date")
        JsonNullable<LocalDate> deliveryDate,
        @Schema(type = "number",description = "Line number")
        @NotEmptyOrNull
        JsonNullable<Integer> lineNumber,
        @Schema(type = "number",description = "Item type",allowableValues = {"STOCK (0)","SERVICE (1)", "EXPENSE (2)", "FIXED_ASSET (3)"})
        JsonNullable<ItemtypeEnum> itemType,
        @Schema(type = "string", format = "uuid", description = "Item ID")
        JsonNullable<UUID> itemId,
        @Schema(type = "string", format = "uuid", description = "Unit ID")
        JsonNullable<UUID> unitId,
        @Schema(type = "number",description = "Quantity")
        JsonNullable<BigDecimal> quantity,
        @Schema(type = "number",description = "Delivered quantity")
        JsonNullable<BigDecimal> deliveredQuantity,
        @Schema(type = "string", format = "uuid", description = "Warehouse ID")
        JsonNullable<UUID> warehouseId,
        @Schema(type = "string", format = "uuid", description = "Responsibility center ID")
        JsonNullable<UUID> responsibilityCenterId,
        @Schema(type = "string", format = "uuid", description = "Project ID")
        JsonNullable<UUID> projectId,
        @Schema(type = "string",description = "Description")
        JsonNullable<String> description,
        @Schema(type = "string", format = "uuid", description = "Batch ID")
        JsonNullable<UUID> batchId,
        @Schema(type = "string", format = "uuid", description = "Requested by")
        JsonNullable<UUID> requestedBy,
        @Schema(type = "boolean",description = "Is confirmed")
        JsonNullable<Boolean> isConfirmed,
        @Schema(type = "string", format = "uuid", description = "Approver user ID")
        JsonNullable<UUID> approverUserId,
        @Schema(type = "boolean",description = "Is closed")
        JsonNullable<Boolean> isClosed,
        @Schema(type = "string", format = "uuid", description = "Closing reason ID")
        JsonNullable<UUID> closingReasonId,
        @Schema(type = "array",description = "Sizes")
        List<PartialSizeCreateDto>sizes,
        @Schema(type = "array",description = "Colors")
        List<PartialColorCreateDto> colors
) {

        public static PurchaseRequestCreateDetailDto toCreateDto(PurchaseRequestDetailsUpdateDto patchDto) {

                return PurchaseRequestCreateDetailDto.builder()
                        .lineNumber(patchDto.lineNumber().orElse(null))
                        .deliveryDate(patchDto.deliveryDate().orElse(null))
                        .itemType(patchDto.itemType().orElse(null))
                        .itemId(patchDto.itemId().orElse(null))
                        .unitId(patchDto.unitId().orElse(null))
                        .quantity(patchDto.quantity().orElse(null))
                        .deliveredQuantity(patchDto.deliveredQuantity().orElse(null))
                        .warehouseId(patchDto.warehouseId().orElse(null))
                        .responsibilityCenterId(patchDto.responsibilityCenterId().orElse(null))
                        .projectId(patchDto.projectId().orElse(null))
                        .description(patchDto.description().orElse(null))
                        .batchId(patchDto.batchId().orElse(null))
                        .requestedBy(patchDto.requestedBy().orElse(null))
                        .isConfirmed(patchDto.isConfirmed().orElse(null))
                        .approverUserId(patchDto.approverUserId().orElse(null))
                        .isClosed(patchDto.isClosed().orElse(null))
                        .closingReasonId(patchDto.closingReasonId().orElse(null))
                        .sizes(patchDto.sizes())
                        .colors(patchDto.colors())
                        .build();
        }


}
