package vasp.backend.dto.movement.common;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.number.OnlyPositiveNumber;


import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public interface BaseMovementLineUpdateFields {

    @Schema(type = "UUID", description = "row id")
    JsonNullable<UUID> id();

    @Schema(type = "number", description = "starts from 1",defaultValue = "1")
    JsonNullable<Integer> lineNumber();

    @Schema(type = "UUID", description = "product id")
    JsonNullable<UUID> productId();

    @Schema(type = "number",description = "product quantity Double value with up to 6 decimal places")
    JsonNullable<BigDecimal> quantity();

    @Schema(type = "uuid",description = "stockUnitId")
    JsonNullable<UUID> stockUnitId();

    @Schema(type = "number",description = "unitPrice")
    @OnlyPositiveNumber
    JsonNullable<BigDecimal> unitPrice();

    @Schema(type = "uuid",description = "subTotal")
    JsonNullable<BigDecimal> subTotal();

    @Schema(type = "uuid",description = "netAmount")
    JsonNullable<BigDecimal> netAmount();

    @Schema(type = "uuid",description = "batchId")
    JsonNullable<UUID> batchId();

    @Schema(type = "uuid",description = "responsibilityCenterId")
    JsonNullable<UUID> responsibilityCenterId();

    @Schema(type = "uuid",description = "projectId")
    JsonNullable<UUID> projectId();

    @Schema(type = "string",description = "lineDescription")
    JsonNullable<String> lineDescription();

    @Schema(type = "array")
    List<PartialColorCreateDto> colors();

    @Schema(type = "array")
    List<PartialSizeCreateDto> sizes();

}