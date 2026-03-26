package vasp.backend.dto.purchasing.fixedAssetsSubGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record FixedAssetsSubGroupUpdateDto(
        @Schema(type = "UUID", description = "mainGroupId") JsonNullable<UUID> mainGroupId,
        @Schema(type = "String", description = "name") JsonNullable<String> name
) {

}
