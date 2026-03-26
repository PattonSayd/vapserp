package vasp.backend.dto.stock.unit;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.Unit;
import vasp.backend.enums.UnitTypeEnum;

import java.util.UUID;

public record UnitDto(UUID id,
                      @NotEmptyOrNull String code,
                      UnitTypeEnum unitType,
                      AuditableDtoImpl auditable) {

    public static UnitDto fromEntity(Unit unit) {
        return new UnitDto(
                unit.getId(),
                unit.getCode(),
                unit.getUnitType(),
                AuditableMapper.fromEntity(unit)
        );
    }
}
