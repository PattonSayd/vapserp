package vasp.backend.dto.customer.storeBranch;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

public record StoreBranchUpdateDto(
        @Schema(type = "string", description = "code",maxLength = 20)
        JsonNullable<String> code,
        @Schema(type = "string", description = "name",maxLength = 150)
        JsonNullable<String> name,
        @Schema(type = "string", description = "tin",maxLength = 20)
        JsonNullable<String> tin,
        @Schema(type = "UUID", description = "representativeId")
        JsonNullable<UUID> representativeId,
        @Schema(type = "UUID", description = "regionId")
        JsonNullable<UUID> regionId,
        @Schema(type = "UUID", description = "customerId")
        JsonNullable<UUID> customerId
) {

}
