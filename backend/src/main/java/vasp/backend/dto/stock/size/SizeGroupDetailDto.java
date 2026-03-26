package vasp.backend.dto.stock.size;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.size.SizeGroupDetail;

import java.util.List;
import java.util.UUID;

public record SizeGroupDetailDto(UUID id, NamedRef size, NamedRef group, List<NamedRef> sizes, AuditableDtoImpl auditable) {

    public static SizeGroupDetailDto fromEntity(SizeGroupDetail sizeGroupDetail,List<NamedRef> sizes) {
        return new SizeGroupDetailDto(
                sizeGroupDetail.getId(),
                new NamedRef(sizeGroupDetail.getSize().getId(), sizeGroupDetail.getSize().getName()),
                new NamedRef(sizeGroupDetail.getSizeGroup().getId(), sizeGroupDetail.getSizeGroup().getName()),
                sizes,
                AuditableMapper.fromEntity(sizeGroupDetail)
        );
    }
}
