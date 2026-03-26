package vasp.backend.dto.security.userGroup;

import vasp.backend.entities.security.user.UserGroup;

import java.util.UUID;

public record UserGroupDto (UUID id,String name) {

    public static UserGroupDto fromEntity(UserGroup userGroup) {
        return new UserGroupDto(userGroup.getId(), userGroup.getName());
    }

    public static UserGroup toEntity(String name) {
        UserGroup userGroup = new UserGroup();
        userGroup.setName(name);
        return userGroup;
    }

}
