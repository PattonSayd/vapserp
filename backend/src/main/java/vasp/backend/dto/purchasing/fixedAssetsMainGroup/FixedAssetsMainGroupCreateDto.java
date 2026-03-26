package vasp.backend.dto.purchasing.fixedAssetsMainGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;

public record FixedAssetsMainGroupCreateDto(
        @NotEmptyOrNull String name
) {

    public static FixedAssetsMainGroup toEntity(FixedAssetsMainGroupCreateDto dto) {
        FixedAssetsMainGroup entity = new FixedAssetsMainGroup();
        entity.setName(dto.name());
        return entity;
    }

    public static FixedAssetsMainGroupCreateDto fromEntity(FixedAssetsMainGroup entity) {
        return new FixedAssetsMainGroupCreateDto(
                entity.getName()
        );
    }
}
