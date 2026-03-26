package vasp.backend.dto.purchasing.returnRequest;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestUpdateDto(
        @Schema(type = "String", description = "Request Date")
        JsonNullable<LocalDate> date,

        @Schema(type = "String", description = "Delivery Date")
        JsonNullable<LocalDate> deliveryDate,

        @Schema(type = "String", description = "Document Serie")
        JsonNullable<String> documentSerial,

        @Schema(type = "Number", description = "Document Number")
        JsonNullable<Long> documentNumber,

        @Schema(type = "String", description = "External Document Number")
        JsonNullable<String> externalDocNo,

        @Schema(type = "String", description = "External Document Date")
        JsonNullable<LocalDate> externalDocDate,

        @Schema(type = "UUID", description = "Supplier")
        JsonNullable<UUID> supplierId,

        @Schema(type = "UUID", description = "Warehouse")
        JsonNullable<UUID> warehouseId,
        @Valid
        @Schema(
                description = "List of patch operations for detail lines",
                type = "array"
        )
        @JsonProperty("details")
        List<JsonPatchRequest<PurchaseReturnRequestLineUpdateDto>> details
) {
}
