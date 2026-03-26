package vasp.backend.dto.purchasing.interWarehouseOrder;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record InterWarehouseOrderUpdateDto(

        @Schema(type = "String", description = "Order Date")
        JsonNullable<LocalDate> date,

        @Schema(type = "String", description = "Delivery Date")
        JsonNullable<LocalDate> deliveryDate,

        @Schema(type = "String", description = "Document Serial")
        JsonNullable<String> documentSerial,

        @Schema(type = "String", description = "External Document Number")
        JsonNullable<String> externalDocNo,

        @Schema(type = "String", description = "External Document Date")
        JsonNullable<LocalDate> externalDocDate,

        @Schema(type = "UUID", description = "From Warehouse")
        JsonNullable<UUID> fromWarehouseId,

        @Schema(type = "UUID", description = "To Warehouse")
        JsonNullable<UUID> toWarehouseId,
        @Valid
        @Schema(
                description = "List of patch operations for detail lines",
                type = "array"
        )
        @JsonProperty("details")
        List<JsonPatchRequest<InterWarehouseOrderLineUpdateDto>> details

) {

}
