package vasp.backend.dto.stock.size;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.size.Size;

import java.util.UUID;

public record SizeDto(UUID id,String name, AuditableDtoImpl auditable) {

    public static SizeDto fromEntity(Size size) {
        return new SizeDto(
                size.getId(),
                size.getName(),
                AuditableMapper.fromEntity(size)
        );
    }

    public static Size toEntity(SizeDto sizeDto) {
        Size size = new Size();
        size.setId(sizeDto.id());
        size.setName(sizeDto.name());
        return size;
    }
}
