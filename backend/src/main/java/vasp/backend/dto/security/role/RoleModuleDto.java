package vasp.backend.dto.security.role;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;
import vasp.backend.dto.FieldNamesWithPermissionsDto;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.TimeScope;
import vasp.backend.enums.ModuleType;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class RoleModuleDto {
    private UUID id;
    private String name;
    private ModuleType type;
    //privileges
    private RecordScope viewRecordScope;
    private TimeScope viewTimeScope;
    private RecordScope createRecordScope;
    private TimeScope createTimeScope;
    private RecordScope updateRecordScope;
    private TimeScope updateTimeScope;
    private RecordScope deleteRecordScope;
    private TimeScope deleteTimeScope;
    //field permissions
    private List<FieldNamesWithPermissionsDto> fieldNames;
    //submenus
    @Builder.Default
    private List<RoleModuleDto> submenus = new ArrayList<>();
}
