package vasp.backend.dto.stock.size;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.size.SizeGroup;

import java.util.UUID;

public record SizeGroupDto(UUID id, String name, AuditableDtoImpl auditable) {

    public static SizeGroupDto fromEntity(SizeGroup size) {
        return new SizeGroupDto(
                size.getId(),
                size.getName(),
                AuditableMapper.fromEntity(size)
        );
    }

    public static SizeGroup toEntity(SizeGroupDto sizeGroupDto) {
        SizeGroup size = new SizeGroup();
        size.setName(sizeGroupDto.name());
        return size;
    }
}
