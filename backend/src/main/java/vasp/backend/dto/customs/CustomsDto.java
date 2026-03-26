package vasp.backend.dto.customs;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.importFiles.Customs;

public record CustomsDto(String name, AuditableDtoImpl auditable) {

    public static CustomsDto fromEntity(Customs entity) {
        return new CustomsDto(
                entity.getName(), AuditableMapper.fromEntity(entity)
        );
    }
}
