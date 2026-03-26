package vasp.backend.dto.security.role;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.security.PrivilegeCreateRequest;

import java.util.List;
import java.util.UUID;

public record RoleCreateDto(UUID id, @NotEmptyOrNull String name, List<PrivilegeCreateRequest> modules) {
}
