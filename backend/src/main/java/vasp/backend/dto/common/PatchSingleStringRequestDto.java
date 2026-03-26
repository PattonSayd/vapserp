package vasp.backend.dto.common;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

public record PatchSingleStringRequestDto(@Schema(type = "string", description = "Name", nullable = true)
                                              JsonNullable<String> name) {
}
