package vasp.backend.dto.customer.customerSubGroup;

import io.swagger.v3.oas.annotations.media.Schema;
import org.openapitools.jackson.nullable.JsonNullable;

import java.util.UUID;

public record CustomerSubGroupUpdateDto(@Schema(type = "UUID", description = "mainGroupId")
                                        JsonNullable<UUID> mainGroupId,
                                        @Schema(type = "string", description = "name",maxLength = 100)
                                        JsonNullable<String>  name) {
}

