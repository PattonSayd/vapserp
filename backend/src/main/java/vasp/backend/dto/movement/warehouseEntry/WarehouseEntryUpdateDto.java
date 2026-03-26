package vasp.backend.dto.movement.warehouseEntry;
import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.movement.common.BaseMovementUpdateFields;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseEntryUpdateDto(@NotNull
                                      JsonNullable<LocalDate> documentDate,
                                      JsonNullable<String> documentSerial,
                                      JsonNullable<String> externalDocumentNumber,
                                      JsonNullable<LocalDate> externalDocumentDate,
                                      JsonNullable<UUID> movementGroup1,
                                      JsonNullable<UUID> movementGroup2,
                                      JsonNullable<UUID> movementGroup3,
                                      @Valid
                                      @Schema(
                                              description = "List of patch operations for detail lines",
                                              type = "array"
                                      )
                                      @JsonProperty("details")
                                      List<JsonPatchRequest<WarehouseEntryDetailsUpdateDto>> details
) implements BaseMovementUpdateFields {
}
