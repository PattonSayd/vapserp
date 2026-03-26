package vasp.backend.dto.stock.serialNumber;

import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.UUID;

@Builder
public record SerialNumberCreateDto(
        @NotEmptyOrNull
        String serialNumber,
        @NotNull
        UUID stockId
) {
}
