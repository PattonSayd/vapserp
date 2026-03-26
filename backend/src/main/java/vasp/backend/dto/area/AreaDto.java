package vasp.backend.dto.area;


import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.area.Area;
import vasp.backend.enums.AreaType;

import java.util.UUID;

@JsonFilter("AREA_DEFINITION_CARD")
public record AreaDto(UUID id,
                      UUID parentId,
                      String code,
                      String name,
                      AreaType areaType,
                      String description,
                      AuditableDtoImpl auditable) {

    public static AreaDto fromEntity(Area area) {
        return new AreaDto(area.getId(),
                area.getParentId(),
                area.getCode(),
                area.getName(),
                area.getAreaType(),
                area.getDescription(),
                AuditableMapper.fromEntity(area));
    }


    public static Area toEntity(AreaDto areaDto) {
        Area s = new Area();
        s.setId(areaDto.id());
        s.setParentId(areaDto.parentId());
        s.setName(areaDto.name());
        s.setCode(areaDto.code());
        s.setAreaType(areaDto.areaType());
        s.setDescription(areaDto.description());
        return s;
    }
}


