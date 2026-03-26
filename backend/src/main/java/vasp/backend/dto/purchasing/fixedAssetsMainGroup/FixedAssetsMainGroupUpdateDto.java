package vasp.backend.dto.purchasing.fixedAssetsMainGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

public record FixedAssetsMainGroupUpdateDto(
        @Schema(type = "String", description = "name")
        JsonNullable<String> name
) {

}
