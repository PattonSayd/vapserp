package vasp.backend.dto.movement.warehouseConsumableExit;

import com.fasterxml.jackson.annotation.JsonFormat;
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
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record WarehouseConsumableExitDetailsCreateDto(@Min(1)
                                                      @NotNullInteger
                                                      Integer lineNumber,
                                                      @NotEmptyOrNull
                                                      UUID productId,
                                                      @JsonFormat(pattern = "yyyy-MM-dd")
                                                      LocalDate deliveryDate,
                                                      @NotEmptyOrNull
                                                      UUID fromWarehouseId,
                                                      @NotZeroPositiveNumber
                                                      BigDecimal quantity,
                                                      @NotEmptyOrNull
                                                      UUID stockUnitId,
                                                      @OnlyPositiveNumber
                                                      BigDecimal unitPrice,
                                                      @OnlyPositiveNumber
                                                      BigDecimal subTotal,
                                                      @OnlyPositiveNumber
                                                      BigDecimal netAmount,
                                                      @OnlyPositiveNumber
                                                      BigDecimal netWeight,
                                                      UUID batchId,
                                                      UUID responsibilityCenterId,
                                                      UUID projectId,
                                                      String lineDescription,
                                                      @NotEmptyOrNull
                                                      UUID expenseId,
                                                      List<UUID> serialNumbers,
                                                      List<PartialColorCreateDto> colors,
                                                      List<PartialSizeCreateDto> sizes) implements BaseMovementLineFields {

    public static StockMovementLine toEntity(WarehouseConsumableExitDetailsCreateDto dto,
                                             StockMovement stockMovement,
                                             BaseMovementMapper mapper) {

        StockMovementLine movementLine = mapper.mapSharedLineFields(dto, stockMovement);
        // 🔄 Transaction Context
        movementLine.setTransactionType(StockTransactionType.CONSUMPTION);
        movementLine.setMovementType(StockMovementType.OUTBOUND);
        movementLine.setDocumentType(StockDocumentType.WAREHOUSE_EXIT_VOUCHER);
        // Map fields from dto to entity as needed
        return movementLine;
    }

}
