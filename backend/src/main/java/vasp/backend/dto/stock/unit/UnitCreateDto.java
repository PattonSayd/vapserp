package vasp.backend.dto.stock.unit;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.UnitTypeEnum;

public record UnitCreateDto(@NotEmptyOrNull String code, UnitTypeEnum unitType) {

    public static UnitCreateDto fromEntity(Unit unit) {
        return new UnitCreateDto(
                unit.getCode(),
                unit.getUnitType()
        );
    }
}
