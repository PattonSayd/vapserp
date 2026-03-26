package vasp.backend.dto.stock.color;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.entities.stock.color.ColorGroupDetail;

import java.util.List;
import java.util.UUID;

public record ColorGroupDetailDto(UUID id, List<NamedRef> colors, NamedRef colorGroup, AuditableDtoImpl auditable) {

    public static ColorGroupDetailDto fromEntity(ColorGroupDetail colorGroupDetail,
                                                 List<NamedRef> colors) {
        return new ColorGroupDetailDto(
                colorGroupDetail.getId(),
                colors,
                new NamedRef(colorGroupDetail.getColorGroup().getId(),colorGroupDetail.getColorGroup().getName()),
                AuditableMapper.fromEntity(colorGroupDetail)
        );
    }

    public static ColorGroupDetail toEntity(ColorGroupDetailDto colorGroupDetailDto) {
        ColorGroupDetail colorGroupDetail = new ColorGroupDetail();
        colorGroupDetail.setId(colorGroupDetailDto.id());
        // Here we only set the IDs, assuming that the actual entities will be fetched elsewhere
        colorGroupDetail.setColor(new Color());
        colorGroupDetail.setColorGroup(new ColorGroup());
        colorGroupDetail.getColorGroup().setId(colorGroupDetailDto.colorGroup().id());
        return colorGroupDetail;
    }

}

