package vasp.backend.dto.movement.common;


import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public interface BaseMovementFields {
    @NotNull
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Schema(type = "date", description = "Document date",format = "date",example = "2025-12-31")
    LocalDate documentDate();
    @Schema(type = "string", description = "Document prefix",example = "ABCD")
    String documentSerial();
    @Schema(type = "string", description = "The number of external document",example = "EXT12345")
    String externalDocumentNumber();
    @Schema(type = "date", description = "The date of external document",example = "2030-01-01")
    LocalDate externalDocumentDate();
    @Schema(type = "UUID", description = "Stock movement group 1")
    UUID movementGroup1();
    @Schema(type = "UUID", description = "Stock movement group 2")
    UUID movementGroup2();
    @Schema(type = "UUID", description = "Stock movement group 2")
    UUID movementGroup3();

    List<? extends BaseMovementLineFields> details();
}