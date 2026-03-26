    package vasp.backend.dto.movement.warehouseCountEntry;

    import com.fasterxml.jackson.annotation.JsonFormat;
    import io.swagger.v3.oas.annotations.media.Schema;
    import jakarta.validation.constraints.Min;
    import lombok.Builder;
    import vasp.backend.annotations.number.NotNullInteger;
    import vasp.backend.annotations.number.NotZeroPositiveNumber;
    import vasp.backend.annotations.number.OnlyPositiveNumber;
    import vasp.backend.annotations.text.NotEmptyOrNull;
    import vasp.backend.dto.movement.common.*;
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
    public record WarehouseCountEntryDetailsCreateDto(@Min(1)
                                                      @NotNullInteger
                                                      Integer lineNumber,
                                                      @NotEmptyOrNull
                                                      UUID productId,
                                                      @JsonFormat(pattern = "yyyy-MM-dd")
                                                      LocalDate deliveryDate,
                                                      @NotEmptyOrNull
                                                      UUID toWarehouseId,
                                                      @NotZeroPositiveNumber
                                                      @Schema(type = "number", format = "decimal", description = "unit price for the line item",example = "10.50")
                                                      BigDecimal quantity,
                                                      @NotEmptyOrNull
                                                      UUID stockUnitId,
                                                      @OnlyPositiveNumber
                                                     @Schema(type = "number", format = "decimal", description = "unit price for the line item")
                                                      BigDecimal unitPrice,
                                                      @OnlyPositiveNumber
                                                      @Schema(type = "number", format = "decimal", description = "Subtotal amount for the line item")
                                                      BigDecimal subTotal,
                                                      @OnlyPositiveNumber
                                                      @Schema(type = "number", format = "decimal", description = "Net  amount for the line item")
                                                      BigDecimal netAmount,
                                                      @OnlyPositiveNumber
                                                      BigDecimal netWeight,
                                                      UUID batchId,
                                                      UUID responsibilityCenterId,
                                                      UUID projectId,
                                                      String lineDescription,
                                                      @NotEmptyOrNull
                                                      UUID expenseId,
                                                      List<String> serialNumbers,
                                                      List<PartialColorCreateDto> colors,
                                                      List<PartialSizeCreateDto> sizes) implements BaseMovementLineFields
    {

        public static StockMovementLine toEntity(WarehouseCountEntryDetailsCreateDto dto,
                                                 StockMovement stockMovement,
                                                 BaseMovementMapper mapper) {

            StockMovementLine movementLine = mapper.mapSharedLineFields(dto, stockMovement);
            // 🔄 Transaction Context
            movementLine.setTransactionType(StockTransactionType.STOCK_OPENING_BALANCE);
            movementLine.setMovementType(StockMovementType.INBOUND);
            movementLine.setDocumentType(StockDocumentType.WAREHOUSE_ENTRY_VOUCHER);
            // Map fields from dto to entity as needed
            return movementLine;
        }

    }
