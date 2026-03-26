package vasp.backend.dto.movement.warehouseEntry;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import lombok.Builder;
import vasp.backend.annotations.number.NotNullInteger;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.BaseMovementLineFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Builder
public record WarehouseEntryDetailsCreateDto(
                                             Integer lineNumber,
                                             UUID productId,
                                             @NotEmptyOrNull
                                             UUID toWarehouseId,
                                             @Schema(type = "number", format = "decimal", description = "net amount", example = "100.00")
                                             @NotZeroPositiveNumber
                                             BigDecimal quantity,
                                             @NotEmptyOrNull
                                             UUID stockUnitId,
                                             @OnlyPositiveNumber
                                             @Schema(type = "number", format = "decimal", description = "unit price", example = "100.00")
                                             BigDecimal unitPrice,
                                             @OnlyPositiveNumber
                                             @Schema(type = "number", format = "decimal", description = "sub total amount", example = "100.00")
                                             BigDecimal subTotal,
                                             @OnlyPositiveNumber
                                             @Schema(type = "number", format = "decimal", description = "net amount", example = "100.00")
                                             BigDecimal netAmount,
                                             UUID batchId,
                                             UUID responsibilityCenterId,
                                             UUID projectId,
                                             String lineDescription,
                                             List<String> serialNumbers,
                                             List<PartialColorCreateDto> colors,
                                             List<PartialSizeCreateDto> sizes) implements BaseMovementLineFields {
    public static StockMovementLine toEntity(WarehouseEntryDetailsCreateDto dto,
                                             StockMovement stockMovement,
                                             BaseMovementMapper mapper,
                                             Warehouse toWarehouse) {
        // 🧱 Map shared fields
       return mapper.mapSharedLineFields(dto, stockMovement,null,toWarehouse);
    }

}
