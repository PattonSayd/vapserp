package vasp.backend.dto.movement.warehouseShipping;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.movement.common.BaseMovementUpdateFields;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseShippingUpdateDto(
         JsonNullable<LocalDate> documentDate,
         JsonNullable<String> externalDocumentNumber,
         JsonNullable<LocalDate> externalDocumentDate,
         JsonNullable<UUID> movementGroup1,
        JsonNullable<UUID> movementGroup2,
       JsonNullable<UUID> movementGroup3,
        JsonNullable<UUID> fromWarehouseId,
        JsonNullable<UUID> toWarehouseId,
         JsonNullable<UUID> shippingWarehouseId,

        @Schema(
                description = "List of patch operations for detail lines",
                type = "array"
        )
        List<JsonPatchRequest<WarehouseShippingDetailsUpdateDto>> details
) implements BaseMovementUpdateFields {

}
