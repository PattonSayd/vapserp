package vasp.backend.dto.security;

import vasp.backend.dto.FieldPermissionDto;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.security.Privilege;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.TimeScope;

import java.util.List;
import java.util.UUID;

public record PrivilegeDto(
        UUID id,
        NamedRef document,
        RecordScope viewRecordScope,
        TimeScope viewTimeScope,
        RecordScope createRecordScope,
        TimeScope createTimeScope,
        RecordScope updateRecordScope,
        TimeScope updateTimeScope,
        RecordScope deleteRecordScope,
        TimeScope deleteTimeScope,
        List<FieldPermissionDto> fieldPermissions
) {

    public static PrivilegeDto fromEntity(Privilege privilege, List<FieldPermissionDto> fieldPermissions) {
        return new PrivilegeDto(
                privilege.getId(),
                new NamedRef(privilege.getModule().getId(), privilege.getModule().getDisplayName()),
                privilege.getViewRecordScope(),
                privilege.getViewTimeScope(),
                privilege.getCreateRecordScope(),
                privilege.getCreateTimeScope(),
                privilege.getUpdateRecordScope(),
                privilege.getUpdateTimeScope(),
                privilege.getDeleteRecordScope(),
                privilege.getDeleteTimeScope(),
                fieldPermissions != null ? fieldPermissions : List.of()
        );
    }
}
