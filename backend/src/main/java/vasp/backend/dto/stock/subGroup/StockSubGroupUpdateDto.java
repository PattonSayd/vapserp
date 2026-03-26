package vasp.backend.dto.stock.subGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record StockSubGroupUpdateDto(@Schema(type = "UUID", description = "mainGroupId")
                                     JsonNullable<UUID> mainGroupId,
                                     @Schema(type = "string", description = "name",maxLength = 100)
                                     JsonNullable<String>  name) {
}

