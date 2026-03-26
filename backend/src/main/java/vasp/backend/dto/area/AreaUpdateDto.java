package vasp.backend.dto.area;

import com.fasterxml.jackson.annotation.JsonInclude;
import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.enums.AreaType;

import java.util.UUID;

public record AreaUpdateDto(
        @Schema(type = "UUID", description = "parentId")
        JsonNullable<UUID> parentId,
        @Schema(type = "String", description = "code")
        JsonNullable<String> code,
        @Schema(type = "String", description = "name")
        JsonNullable<String> name,
        @Schema(type = "Integer", description = "REGION | COUNTRY | CITY | DISTRICT | NEIGHBORHOOD",nullable = true)
        JsonNullable<AreaType> areaType,
        @Schema(type = "String", description = "description")
        JsonNullable<String> description) {
}
