package vasp.backend.dto.security.user;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.User;

import java.util.UUID;

public record UserListDto(UUID id,
                          String username,
                          String fullName,
                          String email,
                          Boolean isActive,
                          NamedRef role,
                          NamedRef userGroup) {

    public static UserListDto fromEntity(User usr) {
        return new UserListDto(usr.getId(),
                usr.getUsername(),
                usr.getFullName(),
                usr.getEmail(),
                usr.isActive(),
                usr.getRole() != null ? new NamedRef(usr.getRole().getId(),usr.getRole().getName()) : null,
                usr.getUserGroup() != null ? new NamedRef(usr.getUserGroup().getId(), usr.getUserGroup().getName()) : null);
    }
}
