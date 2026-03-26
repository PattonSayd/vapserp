package vasp.backend.dto.purchasing.customs;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.importFiles.Customs;

import java.util.UUID;

public record CustomsDto(
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {

    public static CustomsDto fromEntity(Customs entity) {
        return new CustomsDto(
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }
}
