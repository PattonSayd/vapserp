package vasp.backend.dto.purchasing.assignedDepartment;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.AssignedDepartment;

public record AssignedDepartmentCreateDto(
        @NotEmptyOrNull String code,
        @NotEmptyOrNull String name
) {

    public static AssignedDepartment toEntity(AssignedDepartmentCreateDto dto) {
        AssignedDepartment entity = new AssignedDepartment();
        entity.setCode(dto.code());
        entity.setName(dto.name());
        return entity;
    }

    public static AssignedDepartmentCreateDto fromEntity(AssignedDepartment entity) {
        return new AssignedDepartmentCreateDto(
                entity.getCode(),
                entity.getName()
        );
    }
}
