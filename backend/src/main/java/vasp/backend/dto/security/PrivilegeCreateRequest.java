package vasp.backend.dto.security;

import vasp.backend.dto.FieldNamesWithPermissionsDto;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.TimeScope;

import java.util.List;
import java.util.UUID;

public record PrivilegeCreateRequest(
        UUID moduleId,
        RecordScope viewRecordScope,
        TimeScope viewTimeScope,
        RecordScope createRecordScope,
        TimeScope createTimeScope,
        RecordScope updateRecordScope,
        TimeScope updateTimeScope,
        RecordScope deleteRecordScope,
        TimeScope deleteTimeScope,
        List<FieldNamesWithPermissionsDto> fieldPermissions
) {
}
