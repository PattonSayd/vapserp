package vasp.backend.dto.common;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.annotation.Nullable;

import java.util.UUID;


public record DocumentResponseDto(
        @Nullable @JsonProperty("id") UUID id,
        @Nullable @JsonProperty("doc_serial") String documentSerial,
        @Nullable @JsonProperty("doc_number") Long docNumber) {
    @JsonCreator
    public DocumentResponseDto {
    }

}
