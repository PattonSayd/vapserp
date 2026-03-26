package vasp.backend.dto.stock.color;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.color.ColorGroup;

import java.util.UUID;


public record ColorGroupDto(UUID id,
                            String name,
                            AuditableDtoImpl auditable) {

    public static ColorGroupDto fromEntity(ColorGroup color) {
        return new ColorGroupDto(
                color.getId(),
                color.getName(),
                AuditableMapper.fromEntity(color)
                );
    }

    public static ColorGroup toEntity(ColorGroupDto colorDto) {
        ColorGroup color = new ColorGroup();
        color.setName(colorDto.name());
        return color;
    }
}
