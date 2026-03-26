package vasp.backend.dto.stock.size;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.List;
import java.util.UUID;


public record SizeGroupDetailUpdateDto(
        @Schema(type = "UUID", description = "groupId")
        JsonNullable<String> groupId,
        @Schema(type = "array", description = "sizeIds")
        List<UUID> sizeIds) {
}