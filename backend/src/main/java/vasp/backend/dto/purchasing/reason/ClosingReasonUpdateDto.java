package vasp.backend.dto.purchasing.reason;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Size;
import org.openapitools.jackson.nullable.JsonNullable;

public record ClosingReasonUpdateDto

                                      (
                                       @Schema(type = "string", description = "name of closing reason")
                                      JsonNullable<String> name,
                                       @Schema(type = "string", description = "description of closing reason")
                                       @Size(max = 200)
                                     JsonNullable<String > clsDescription){

}

