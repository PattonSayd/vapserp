package vasp.backend.dto.employee;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

public record EmployeeUpdateDto(
        @Schema(type = "String", description = "name")
        JsonNullable<String> name
) {
}
