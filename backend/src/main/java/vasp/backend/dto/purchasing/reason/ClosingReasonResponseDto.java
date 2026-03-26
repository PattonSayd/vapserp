package vasp.backend.dto.purchasing.reason;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.purchasing.ClosingReason;

import java.util.UUID;

public record ClosingReasonResponseDto(
        UUID id,
        String name,
        String description,
        AuditableDtoImpl auditableDto
) {

    public static ClosingReasonResponseDto toDto(ClosingReason entity) {
        return new ClosingReasonResponseDto(
                entity.getId(),
                entity.getName(),
                entity.getDescription(),
               AuditableMapper.fromEntity(entity)
        );
    }
}

