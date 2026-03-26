package vasp.backend.dto.common;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.annotation.Nullable;

import java.util.UUID;

public record NameIdCode(@Nullable @JsonProperty("id") UUID id, String code , @Nullable @JsonProperty("name") String name) {

    @JsonCreator
    public NameIdCode {
    }
}
