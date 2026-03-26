package vasp.backend.dto.purchasing.fixedAssetsSubGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.FixedAssetsMainGroup;
import vasp.backend.entities.purchasing.FixedAssetsSubGroup;

import java.util.UUID;

public record FixedAssetsSubGroupCreateDto(
        @NotEmptyOrNull UUID mainGroupId,
        @NotEmptyOrNull String name
) {

    public static FixedAssetsSubGroup toEntity(FixedAssetsSubGroupCreateDto dto,
                                               FixedAssetsMainGroup mainGroup) {
        FixedAssetsSubGroup entity = new FixedAssetsSubGroup();
        entity.setMainGroup(mainGroup);
        entity.setName(dto.name());
        return entity;
    }

    public static FixedAssetsSubGroupCreateDto fromEntity(FixedAssetsSubGroup entity) {
        return new FixedAssetsSubGroupCreateDto(
                entity.getMainGroup() != null ? entity.getMainGroup().getId() : null,
                entity.getName()
        );
    }
}
