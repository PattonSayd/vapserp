package vasp.backend.dto;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.ResponsibilityCenter;

import java.util.UUID;

public record ResponsibilityCenterDto (UUID id, String name, AuditableDtoImpl auditable) {

    public static ResponsibilityCenterDto fromEntity(ResponsibilityCenter rc) {
        return new ResponsibilityCenterDto(
                rc.getId(),
                rc.getName(),
                AuditableMapper.fromEntity(rc)
        );
    }
}
