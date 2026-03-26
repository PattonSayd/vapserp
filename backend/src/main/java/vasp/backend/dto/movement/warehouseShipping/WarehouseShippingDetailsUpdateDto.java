package vasp.backend.dto.movement.warehouseShipping;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotNull;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.dto.movement.common.*;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseShippingDetailsUpdateDto(
        JsonNullable<UUID> id,
        JsonNullable<Integer> lineNumber,
        JsonNullable<UUID> productId,
        JsonNullable<BigDecimal> quantity,
        JsonNullable<UUID> stockUnitId,
        JsonNullable<BigDecimal> unitPrice,
        @OnlyPositiveNumber
        JsonNullable<BigDecimal> subTotal,
        @OnlyPositiveNumber
        JsonNullable<BigDecimal> netAmount,
        JsonNullable<UUID> responsibilityCenterId,
        JsonNullable<UUID> projectId,
        JsonNullable<String>  lineDescription,
        JsonNullable<UUID>  batchId,
        @JsonFormat(pattern = "yyyy-MM-dd")
        JsonNullable<LocalDate> deliveryDate,
        @NotNull
        JsonNullable<Boolean> isDelivered,
        List<UUID> serialNumbers,
        List<PartialSizeCreateDto> sizes,
        List<PartialColorCreateDto> colors
) implements BaseMovementLineUpdateFields {

}
