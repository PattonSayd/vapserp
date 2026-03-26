package vasp.backend.dto.area;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.enums.AreaType;

import java.util.UUID;

public record AreaCreateDto(
        UUID parentId,
        @NotEmptyOrNull String code,
        @NotEmptyOrNull String name,
        @NotNull AreaType areaType,
        String description) {
}
