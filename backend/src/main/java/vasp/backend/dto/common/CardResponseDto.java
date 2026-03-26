package vasp.backend.dto.common;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.annotation.Nullable;

import java.util.UUID;

public record CardResponseDto(
        @Nullable @JsonProperty("id") UUID id,
        @Nullable @JsonProperty("code") String code) {
    @JsonCreator
    public CardResponseDto {
    }
}
