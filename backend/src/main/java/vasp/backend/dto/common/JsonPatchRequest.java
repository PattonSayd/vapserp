package vasp.backend.dto.common;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Schema(description = "Generic JSON Patch request wrapper. Wraps a value and defines the operation (ADD, REMOVE, etc).")
public class JsonPatchRequest<T> {
    @Schema(
            description = "Operation type",
            example = "ADD",
            allowableValues = {"ADD", "REPLACE", "REMOVE"}
    )
    @JsonProperty("operation")
    private Operation operation;

    @Schema(
            description = "The value/payload for the operation"
    )
    private T value;
    public enum Operation {
        ADD,
        REMOVE,
        REPLACE,
        TEST
    }
}
