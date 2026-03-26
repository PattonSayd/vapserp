package vasp.backend.dto.purchasing.assignedDepartment;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

public record AssignedDepartmentUpdateDto(
        @Schema(type = "String", description = "Code")
        JsonNullable<String> code,
        @Schema(type = "String", description = "Name")
        JsonNullable<String> name
) {

}
