package vasp.backend.service.security;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.FieldNamesWithPermissionsDto;
import vasp.backend.dto.ModuleDto;
import vasp.backend.entities.module.Module;
import vasp.backend.entities.security.*;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.ModuleType;
import vasp.backend.repositories.ModuleRepository;
import vasp.backend.repositories.security.FieldPermissionRepository;
import vasp.backend.repositories.security.PrivilegeRepository;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class ModuleService {
    private final ModuleRepository moduleRepository;
    private final UserService userService;
    private final FieldPermissionRepository fieldPermissionRepository;
    private final PrivilegeRepository privilegeRepository;

    public ModuleService(ModuleRepository moduleRepository, UserService userService, FieldPermissionRepository fieldPermissionRepository, PrivilegeRepository privilegeRepository) {
        this.moduleRepository = moduleRepository;
        this.userService = userService;
        this.fieldPermissionRepository = fieldPermissionRepository;
        this.privilegeRepository = privilegeRepository;
    }

    @Transactional(readOnly = true)
    public List<ModuleDto> buildModuleTree(List<Module> modules, Boolean showAll, Boolean withFields) {
        UUID roleId = userService.currentRoleId();
        List<Privilege> privilegeModules = privilegeRepository.findByRoleId(roleId);

        Map<UUID, Privilege> privilegeModuleMap = privilegeModules.stream()
                .collect(Collectors.toMap(rm -> rm.getModule().getId(), rm -> rm));

        // 1. Determine visible modules
        Set<UUID> visibleModuleIds = determineVisibleModules(modules, privilegeModules, showAll);

        // 2. Build ModuleDto map
        Map<UUID, ModuleDto> dtoMap = modules.stream()
                .filter(m -> visibleModuleIds.contains(m.getId()))
                .collect(Collectors.toMap(
                        Module::getId,
                        m -> buildModuleDto(m, privilegeModuleMap.get(m.getId()), showAll, withFields)
                ));

        // 3. Build hierarchical tree
        return buildModuleTreeStructure(modules, dtoMap, visibleModuleIds);
    }

    /**
     * Determine which modules are visible based on showAll and RoleModule permissions.
     */
    private Set<UUID> determineVisibleModules(List<Module> modules, List<Privilege> privilegeModules, Boolean showAll) {
        Set<UUID> visibleModuleIds = modules.stream()
                .map(Module::getId)
                .collect(Collectors.toSet());

        if (Boolean.FALSE.equals(showAll)) {
            for (Privilege rm : privilegeModules) {
                if (rm.getViewRecordScope().equals(RecordScope.NONE)) {
                    visibleModuleIds.remove(rm.getModule().getId());
                }
            }
        }
        return visibleModuleIds;
    }

    /**
     * Build ModuleDto for a single module, including permissions and field permissions.
     */
    private ModuleDto buildModuleDto(Module module, Privilege rm, Boolean showAll, Boolean withFields) {
        ModuleType type = ModuleType.valueOf(module.getType());

        RecordScope viewRecordScope = null;
        TimeScope viewTimeScope = null;
        RecordScope createRecordScope = null;
        TimeScope createTimeScope = null;
        RecordScope updateRecordScope = null;
        TimeScope updateTimeScope = null;
        RecordScope deleteRecordScope = null;
        TimeScope deleteTimeScope = null;
        List<FieldNamesWithPermissionsDto> fieldNamesWithPermissions = null;

        Set<ModuleType> typesWithPermissions = EnumSet.of(
                ModuleType.DEFINITION_CARD,
                ModuleType.DOCUMENT,
                ModuleType.LEDGER,
                ModuleType.OPERATION,
                ModuleType.REPORT
        );

        if (typesWithPermissions.contains(type)) {
            if (Boolean.TRUE.equals(showAll)) {
                // Show all modules with default permissions
                viewRecordScope = RecordScope.NONE;
                viewTimeScope = TimeScope.ANY;
                createRecordScope = RecordScope.NONE;
                createTimeScope = TimeScope.ANY;
                updateRecordScope = RecordScope.NONE;
                updateTimeScope = TimeScope.ANY;
                deleteRecordScope = RecordScope.NONE;
                deleteTimeScope = TimeScope.ANY;
                fieldNamesWithPermissions = withFields ? getFieldPermissions(module) : Collections.emptyList();
            } else if (rm != null) {
                // Permissions from Privilege
                viewRecordScope = rm.getViewRecordScope();
                viewTimeScope = rm.getViewTimeScope();
                createRecordScope = rm.getCreateRecordScope();
                createTimeScope = rm.getCreateTimeScope();
                updateRecordScope = rm.getUpdateRecordScope();
                updateTimeScope = rm.getUpdateTimeScope();
                deleteRecordScope = rm.getDeleteRecordScope();
                deleteTimeScope = rm.getDeleteTimeScope();
                fieldNamesWithPermissions = withFields ? getFieldPermissions(module) : null;
            }
            // If rm == null and showAll = false -> all fields remain null
        }

        return new ModuleDto(
                module.getId(),
                module.getParent() != null ? ModuleDto.fromEntity(module.getParent()) : null,
                module.getOrderNumber(),
                module.getName(),
                module.getDisplayName(),
                module.getUrl(),
                module.getIcon(),
                type,
                viewRecordScope,
                viewTimeScope,
                createRecordScope,
                createTimeScope,
                updateRecordScope,
                updateTimeScope,
                deleteRecordScope,
                deleteTimeScope,
                fieldNamesWithPermissions,
                new ArrayList<>()
        );
    }

    /**
     * Load field permissions for a module.
     */
    private List<FieldNamesWithPermissionsDto> getFieldPermissions(Module module) {
        return Arrays.stream(ModuleItemEnum.values())
                .filter(e -> e.name().equalsIgnoreCase(module.getName()))
                .findFirst()
                .map(ModuleItemEnum::getFields)
                .map(fields -> fields.stream()
                        .map(fieldName -> {
                            Optional<FieldPermission> perm = fieldPermissionRepository
                                    .findByDocNameAndFieldName(module.getName().toLowerCase(), fieldName);
                            return new FieldNamesWithPermissionsDto(
                                    fieldName,
                                    perm.map(FieldPermission::isEdit).orElse(false),
                                    perm.map(FieldPermission::isView).orElse(false)
                            );
                        })
                        .toList())
                .orElse(Collections.emptyList());
    }

    /**
     * Build the hierarchical tree of modules and remove empty parent groups.
     */
    private List<ModuleDto> buildModuleTreeStructure(List<Module> modules, Map<UUID, ModuleDto> dtoMap, Set<UUID> visibleModuleIds) {
        List<ModuleDto> roots = new ArrayList<>();

        // First, build the tree structure
        for (Module m : modules) {
            if (!visibleModuleIds.contains(m.getId())) continue;

            ModuleDto dto = dtoMap.get(m.getId());
            if (m.getParent() == null) {
                roots.add(dto);
            } else {
                ModuleDto parentDto = dtoMap.get(m.getParent().getId());
                if (parentDto != null) {
                    parentDto.getSubmenus().add(dto);
                }
            }
        }

        // Then, remove empty parents recursively
        return removeEmptyParents(roots);
    }

    /**
     * Recursively remove parent modules that have no children.
     * Only keeps parents that are actual menu items (not just groups) or have visible children.
     */
    private List<ModuleDto> removeEmptyParents(List<ModuleDto> modules) {
        List<ModuleDto> result = new ArrayList<>();

        for (ModuleDto module : modules) {
            // Recursively clean children first
            if (!module.getSubmenus().isEmpty()) {
                List<ModuleDto> cleanedChildren = removeEmptyParents(module.getSubmenus());
                module.setSubmenus(cleanedChildren);
            }

            // Keep this module if:
            // 1. It has visible children after cleaning, OR
            // 2. It's a leaf node (actual menu item, not just a group), OR
            // 3. It's a module with permissions (has actual functionality)
            if (!module.getSubmenus().isEmpty() ||
                    module.getType() != ModuleType.GROUP || // Adjust based on how you identify group-only modules
                    module.getViewRecordScope() != null) {
                if (!module.getSubmenus().isEmpty() ||
                        module.getType() != ModuleType.MODULE || // Adjust based on how you identify group-only modules
                        module.getViewRecordScope() != null) {
                    // Has permissions = actual menu item
                    result.add(module);
                }
            }


        }

        return result;
    }


    @Transactional(readOnly = true)
    public List<Module> findAllOrderedByOrderNumberAsc() {
        return moduleRepository.findAllByOrderByOrderNumberAsc();
    }

    @Transactional(readOnly = true)
    public List<ModuleDto> getModuleTree(Boolean showAll, Boolean withFields) {
        List<Module> modules = findAllOrderedByOrderNumberAsc();
        return buildModuleTree(modules, showAll, withFields);
    }

    public List<Module> findAllById(Set<UUID> moduleIds) {
        return moduleRepository.findAllById(moduleIds);
    }
}
