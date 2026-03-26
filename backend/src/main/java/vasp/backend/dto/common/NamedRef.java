package vasp.backend.dto.common;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.annotation.Nullable;

import java.util.UUID;

public record NamedRef(@Nullable @JsonProperty("id") UUID id,@Nullable @JsonProperty("name") String name) {

    @JsonCreator
    public NamedRef {
    }
}
