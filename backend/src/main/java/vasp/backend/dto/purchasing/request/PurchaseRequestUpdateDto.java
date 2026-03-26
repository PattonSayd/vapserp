package vasp.backend.dto.purchasing.request;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseRequestUpdateDto(
     @Schema(type = "string", format = "uuid", description = "Movement Group 1 ID")
    JsonNullable<UUID> movementGroup1,
    @Schema(type = "string", format = "uuid", description = "Movement Group 2 ID")
    JsonNullable<UUID> movementGroup2,
    @Schema(type = "string", format = "uuid", description = "Movement Group 3 ID")
    JsonNullable<UUID> movementGroup3,
    @Schema(type = "string", format = "date", description = "Date")
    @NotNull
    JsonNullable<LocalDate> date,
    @Schema(type = "string",description = "Document Serial", example = "TEST")
    @NotNull
    JsonNullable<String> documentSerial,
    @Schema(description = "Document Number", example = "EXT-2334")
    JsonNullable<String> externalDocumentNo,
    @Schema(type = "string", format = "date", description = "External Document Date", example = "2025-11-25")
    JsonNullable<LocalDate> externalDocumentDate,
    @Schema(type = "array", description = "Details")
    @Valid
    List<JsonPatchRequest<PurchaseRequestDetailsUpdateDto>> details
) {}
