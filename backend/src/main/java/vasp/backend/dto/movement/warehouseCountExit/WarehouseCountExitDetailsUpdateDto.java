    package vasp.backend.dto.movement.warehouseCountExit;

    import io.swagger.v3.oas.annotations.media.Schema;
    import org.openapitools.jackson.nullable.JsonNullable;
    import vasp.backend.annotations.number.OnlyPositiveNumber;
    import vasp.backend.annotations.text.NotEmptyOrNull;
    import vasp.backend.dto.movement.common.BaseMovementLineUpdateFields;
    import vasp.backend.dto.movement.common.PartialColorCreateDto;
    import vasp.backend.dto.movement.common.PartialSizeCreateDto;

    import java.math.BigDecimal;
    import java.time.LocalDate;
    import java.util.List;
    import java.util.UUID;

    public record WarehouseCountExitDetailsUpdateDto(
                                                      JsonNullable<UUID> id,
                                                      JsonNullable<Integer> lineNumber,
                                                      JsonNullable<UUID> productId,
                                                      @Schema(type = "date", description = "delivery date",format = "yyyy-MM-dd")
                                                      JsonNullable<LocalDate> deliveryDate,
                                                      @Schema(type = "UUID", description = "warehouse where stock will entry")
                                                      JsonNullable<UUID> fromWarehouse,
                                                      JsonNullable<BigDecimal> quantity,
                                                      @Schema(type = "UUID", description = "stock unit id")
                                                      JsonNullable<UUID> stockUnitId,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal> unitPrice,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal>  subTotal,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal>  netAmount,
                                                      @OnlyPositiveNumber
                                                      Double netWeight,
                                                      JsonNullable<UUID>  batchId,
                                                      JsonNullable<UUID>  responsibilityCenterId,
                                                      JsonNullable<UUID>  projectId,
                                                      JsonNullable<String>  lineDescription,
                                                      @NotEmptyOrNull
                                                      UUID expenseId,
                                                      List<String> serialNumbers,
                                                      List<PartialColorCreateDto> colors,
                                                      List<PartialSizeCreateDto> sizes)
        implements BaseMovementLineUpdateFields
    {

    }
