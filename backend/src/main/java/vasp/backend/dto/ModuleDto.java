package vasp.backend.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;
import vasp.backend.entities.module.Module;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.TimeScope;
import vasp.backend.enums.ModuleType;

import java.util.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ModuleDto {
    private UUID id;
    private ModuleDto parent;
    private Integer orderNumber;
    private String name;
    private String displayName;
    private String url;
    private String icon;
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
    private List<ModuleDto> submenus = new ArrayList<>();

    /**
     * Convert Module entity to ModuleDto
     *
     * @param module the Module entity
     *
     * @return the corresponding ModuleDto
     */
    public static ModuleDto fromEntity(Module module) {
        ModuleDto dto = new ModuleDto();
        dto.setId(module.getId());
        dto.setOrderNumber(module.getOrderNumber());
        dto.setName(module.getName());
        dto.setDisplayName(module.getDisplayName());
        dto.setUrl(module.getUrl());
        dto.setIcon(module.getIcon());
        dto.setType(ModuleType.valueOf(module.getType()));
        return dto;
    }

    /**
     * Convert ModuleDto to Module entity
     *
     * @return the corresponding Module entity
     */
    public Module toEntity() {
        Module module = new Module();
        module.setId(this.id);
        module.setParent(this.parent != null ? this.parent.toEntity() : null);
        module.setOrderNumber(this.orderNumber);
        module.setName(this.name);
        module.setDisplayName(this.displayName);
        module.setUrl(this.url);
        module.setIcon(this.icon);
        module.setType(this.type.name());
        return module;
    }
}
