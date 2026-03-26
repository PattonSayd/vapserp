    package vasp.backend.dto.movement.warehouseCountEntry;

    import io.swagger.v3.oas.annotations.media.Schema;
    import org.openapitools.jackson.nullable.JsonNullable;
    import vasp.backend.annotations.number.OnlyPositiveNumber;
    import vasp.backend.annotations.text.NotEmptyOrNull;
    import vasp.backend.dto.common.NamedRef;
    import vasp.backend.dto.movement.common.BaseMovementLineUpdateFields;
    import vasp.backend.dto.movement.common.PartialColorCreateDto;
    import vasp.backend.dto.movement.common.PartialSizeCreateDto;

    import java.math.BigDecimal;
    import java.util.List;
    import java.util.UUID;

    public record WarehouseCountEntryDetailsUpdateDto(
                                                      JsonNullable<UUID> id,
                                                      JsonNullable<Integer> lineNumber,
                                                      JsonNullable<UUID> productId,
                                                      @Schema(type = "UUID", description = "warehouse where stock will entry")
                                                      @NotEmptyOrNull
                                                      JsonNullable<UUID> toWarehouseId,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal> quantity,
                                                      @Schema(type = "UUID", description = "stock unit id")
                                                      JsonNullable<UUID> stockUnitId,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal> unitPrice,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal> subTotal,
                                                      @OnlyPositiveNumber
                                                      JsonNullable<BigDecimal> netAmount,
                                                      @Schema(type = "number", description = "stock net weight")
                                                      @OnlyPositiveNumber
                                                      JsonNullable<Double>  netWeight,
                                                      JsonNullable<UUID> batchId,
                                                      JsonNullable<UUID> responsibilityCenterId,
                                                      JsonNullable<UUID> projectId,
                                                      @Schema(type = "String", description = "line description")
                                                      JsonNullable<String> lineDescription,
                                                      @Schema(type = "UUID", description = "expense")
                                                      JsonNullable<UUID> expenseId,
                                                      @Schema(type = "array", description = "serial numbers",implementation = NamedRef.class)
                                                      List<NamedRef> serialNumbers,
                                                      @Schema(type = "array", description = "colors",implementation = PartialColorCreateDto.class)
                                                      List<PartialColorCreateDto> colors,
                                                      @Schema(type = "array", description = "sizes", implementation = PartialSizeCreateDto.class)
                                                      List<PartialSizeCreateDto> sizes
    ) implements BaseMovementLineUpdateFields
    {

    }
