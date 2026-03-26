package vasp.backend.dto;

import vasp.backend.dto.security.role.RoleModuleDto;
import vasp.backend.entities.security.Role;

import java.util.List;
import java.util.UUID;

public record RoleDto(UUID id, String name, List<RoleModuleDto> modules) {

    public static RoleDto fromEntity(Role role, List<RoleModuleDto> modules) {
        return new RoleDto(role.getId(), role.getName(), modules);
    }

    public static Role toEntity(RoleDto dto) {
        Role role = new Role();
        role.setId(dto.id);
        role.setName(dto.name());
        return role;
    }
}
