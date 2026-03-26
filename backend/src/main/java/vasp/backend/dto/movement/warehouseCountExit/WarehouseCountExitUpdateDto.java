package vasp.backend.dto.movement.warehouseCountExit;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.movement.common.BaseMovementUpdateFields;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseCountExitUpdateDto(
                                           @Schema(type = "LocalDate", description = "documentDate")
                                           JsonNullable<LocalDate> documentDate,
                                           @Schema(type = "String", description = "documentSerial")
                                           JsonNullable<String> documentSerial,
                                           @Schema(type = "String", description = "externalDocumentNumber")
                                           JsonNullable<String> externalDocumentNumber,
                                           @Schema(type = "LocalDate", description = "externalDocumentDate")
                                           JsonNullable<LocalDate> externalDocumentDate,
                                           @Schema(type = "UUID", description = "movementGroup1Id")
                                           JsonNullable<UUID> movementGroup1,
                                           @Schema(type = "UUID", description = "movementGroup2Id")
                                           JsonNullable<UUID> movementGroup2,
                                           @Schema(type = "UUID", description = "movementGroup3Id")
                                           JsonNullable<UUID> movementGroup3,
                                           @Schema(type = "List", description = "details")
                                           List<JsonPatchRequest<WarehouseCountExitDetailsUpdateDto>> details
                                       ) implements BaseMovementUpdateFields {


}
