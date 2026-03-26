package vasp.backend.dto.movement.common;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import org.hibernate.validator.constraints.Length;
import org.openapitools.jackson.nullable.JsonNullable;

import java.time.LocalDate;
import java.util.UUID;

public interface BaseMovementUpdateFields {
    @Schema(implementation = LocalDate.class, type = "string", format = "date")
    @NotNull
    @Length(max = 4)
    JsonNullable<LocalDate> documentDate();
    @Schema(type = "String", description = "The external document number associated with the movement")
    JsonNullable<String> externalDocumentNumber();
    @Schema(implementation = LocalDate.class, type = "string", format = "date", description = "The date of the external document associated with the movement")
    @JsonFormat(pattern = "yyyy-MM-dd")
    JsonNullable<LocalDate> externalDocumentDate();
    @Schema(type = "UUID", description = "movementGroup1Id")
    JsonNullable<UUID> movementGroup1();
    @Schema(type = "UUID", description = "movementGroup2Id")
    JsonNullable<UUID> movementGroup2();
    @Schema(type = "UUID", description = "movementGroup3Id")
    JsonNullable<UUID> movementGroup3();
}
