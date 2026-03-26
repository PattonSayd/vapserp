package vasp.backend.dto.purchasing.fixedAsset;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record FixedAssetUpdateDto(
        @Schema(type = "String", description = "Code") JsonNullable<String> code,
        @Schema(type = "String", description = "Name") JsonNullable<String> name,
        @Schema(type = "String", description = "Description") JsonNullable<String> description,
        @Schema(type = "UUID", description = "Unit") JsonNullable<UUID> unitId,
        @Schema(type = "UUID", description = "Assigned Department") JsonNullable<UUID> assignedDepartmentId,
        @Schema(type = "UUID", description = "Assigned EmployeeId") JsonNullable<UUID> assignedEmployeeId,
        @Schema(type = "UUID", description = "Main Group") JsonNullable<UUID> mainGroupId,
        @Schema(type = "UUID", description = "Sub Group") JsonNullable<UUID> subGroupId,
        @Schema(type = "Number", description = "Depreciation Rate") JsonNullable<Double> depreciationRate,
        @Schema(type = "UUID", description = "Accounting Group") JsonNullable<UUID> accountingGroupId
) {

}
