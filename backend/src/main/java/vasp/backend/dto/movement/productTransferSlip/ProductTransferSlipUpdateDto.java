package vasp.backend.dto.movement.productTransferSlip;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.time.LocalDate;
import java.util.UUID;

public record ProductTransferSlipUpdateDto(
        @Schema(implementation = LocalDate.class, type = "string", format = "date")
        JsonNullable<LocalDate> documentDate,
        @Schema(type = "String", description = "documentSerial")
        JsonNullable<String> documentSerial,
        @Schema(type = "String", description = "externalDocumentNumber")
        JsonNullable<String> externalDocumentNumber,
        @Schema(implementation = LocalDate.class, type = "string", format = "date", description = "externalDocumentDate")
        JsonNullable<LocalDate> externalDocumentDate,
        @Schema(type = "UUID", description = "movementGroup1Id")
        JsonNullable<UUID> movementGroup1Id,
        @Schema(type = "UUID", description = "movementGroup2Id")
        JsonNullable<UUID> movementGroup2Id,
        @Schema(type = "UUID", description = "movementGroup3Id")
        JsonNullable<UUID> movementGroup3Id,
        @Schema(type = "UUID", description = "warehouseId")
        JsonNullable<UUID> warehouseId
//        @Valid
//        @Schema(type = "array", implementation = WarehouseCountEntryDetailPatch.class)
//        JsonNullable<List<JsonPatchRequest<ProductTransferSlipDetailsUpdateDto>>> details
)  {

}
