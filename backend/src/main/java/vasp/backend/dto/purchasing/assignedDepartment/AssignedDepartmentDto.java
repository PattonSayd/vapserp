package vasp.backend.dto.purchasing.assignedDepartment;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.purchasing.AssignedDepartment;

import java.util.UUID;

public record AssignedDepartmentDto(
        UUID id,
        String code,
        String name,
        AuditableDtoImpl auditable
) {

    public static AssignedDepartmentDto fromEntity(AssignedDepartment entity) {
        return new AssignedDepartmentDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }
}
