package vasp.backend.dto.stock.color;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.color.Color;

import java.util.List;
import java.util.UUID;

@JsonFilter("COLOR_DEFINITION_CARD")
public record ColorDto(UUID id,
                       String name,
                       String hexCode,
                       AuditableDtoImpl auditable) {

    public static ColorDto fromEntity(Color color) {
        return new ColorDto(
                color.getId(),
                color.getName(),
                color.getHexCode(),
                AuditableMapper.fromEntity(color)
        );
    }

    public static Color toEntity(ColorDto colorDto) {
        Color color = new Color();
        color.setId(colorDto.id());
        color.setName(colorDto.name());
        color.setHexCode(colorDto.hexCode());
        return color;
    }
}
