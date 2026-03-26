package vasp.backend.service.security;

import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.FieldPermissionDto;
import vasp.backend.dto.ModuleDto;
import vasp.backend.dto.security.PrivilegeCreateRequest;
import vasp.backend.dto.security.PrivilegeDto;
import vasp.backend.dto.security.role.RoleModuleDto;
import vasp.backend.entities.module.Module;
import vasp.backend.entities.security.*;
import vasp.backend.enums.ModuleType;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.security.PrivilegeRepository;

import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class PrivilegeService {

    private final PrivilegeRepository privilegeRepository;
    private final ModuleService moduleService;
    private final JdbcTemplate jdbcTemplate;
    private final UserService userService;
    private final FieldPermissionService fieldPermissionService;
    private final EntityManager entityManager;


    @Transactional
    public List<PrivilegeDto> createOrUpdateList(List<PrivilegeCreateRequest> requests, UUID roleId) {

        if (requests.isEmpty()) {
            return Collections.emptyList();
        }

        Set<UUID> moduleIds = requests.stream()
                .map(PrivilegeCreateRequest::moduleId)
                .collect(Collectors.toSet());

        Map<UUID, Module> moduleMap = moduleService.findAllById(moduleIds)
                .stream().collect(Collectors.toMap(Module::getId, m -> m));

        List<Privilege> existingPrivileges =
                privilegeRepository.findByRoleIdInAndModuleIdIn(Set.of(roleId), moduleIds);

        Map<String, Privilege> existingMap = existingPrivileges.stream()
                .collect(Collectors.toMap(
                        p -> p.getRole().getId() + "_" + p.getModule().getId(),
                        p -> p
                ));

        List<Privilege> toSavePrivileges = new ArrayList<>();

        List<FieldPermissionDto> allFieldPermissions = new ArrayList<>();

        for (PrivilegeCreateRequest req : requests) {
            Module md = moduleMap.get(req.moduleId());
            if (md == null) throw new NotFoundException("ModuleDocument not found: " + req.moduleId());

            String key = roleId + "_" + md.getId();

            Privilege p = existingMap.getOrDefault(key, new Privilege());
            p.setRole(ref(Role.class, roleId));
            p.setModule(md);
            p.setViewRecordScope(req.viewRecordScope());
            p.setViewTimeScope(req.viewTimeScope());
            p.setCreateRecordScope(req.createRecordScope());
            p.setCreateTimeScope(req.createTimeScope());
            p.setUpdateRecordScope(req.updateRecordScope());
            p.setUpdateTimeScope(req.updateTimeScope());
            p.setDeleteRecordScope(req.deleteRecordScope());
            p.setDeleteTimeScope(req.deleteTimeScope());

            toSavePrivileges.add(p);

            if (req.fieldPermissions() != null && !req.fieldPermissions().isEmpty()) {
                for (var fp : req.fieldPermissions()) {
                    FieldPermissionDto createDto = new FieldPermissionDto(
                            md.getName(),
                            fp.fieldName(),
                            fp.canEdit(),
                            fp.canView(),
                            roleId
                    );
                    allFieldPermissions.add(createDto);
                }
            }
        }

        List<Privilege> savedPrivileges = privilegeRepository.saveAll(toSavePrivileges);

        if (!allFieldPermissions.isEmpty()) {
            fieldPermissionService.createOrUpdatePermissions(allFieldPermissions);
        }

        return savedPrivileges.stream()
                .map(p -> PrivilegeDto.fromEntity(p, allFieldPermissions))
                .toList();
    }


    @Transactional(readOnly = true)
    public List<PrivilegeDto> findAll() {
        return privilegeRepository.findAll().stream().map((Privilege privilege) -> PrivilegeDto.fromEntity(privilege, null)).toList();
    }

    @Transactional
    public PrivilegeDto findByRoleAndModule(Role role, Module md) {
        return PrivilegeDto.fromEntity(privilegeRepository.findByRoleAndModuleIds(role.getId(), md.getId()), null);
    }

    @Transactional
    public boolean deleteById(UUID id) {
        if (privilegeRepository.existsById(id)) {
            privilegeRepository.deleteById(id);
            return true;
        }
        return false;
    }

    public List<RoleModuleDto> getAllModulesByRoleId(UUID roleId) {
        List<ModuleDto> modules = moduleService.getModuleTree(true, true);
        List<RoleModuleDto> allModules = mapToRoleModules(modules);
        List<Privilege> allPrivileges = roleId == null ? Collections.emptyList() : privilegeRepository.findByRoleId(roleId);

        Map<UUID, Privilege> privilegeMap = allPrivileges.stream()
                .collect(Collectors.toMap(p -> p.getModule().getId(), Function.identity()));

        return allModules.stream()
                .map(module -> mapModuleWithPrivilege(module, privilegeMap))
                .toList();
    }

    private RoleModuleDto mapModuleWithPrivilege(RoleModuleDto module, Map<UUID, Privilege> privilegeMap) {
        Privilege privilege = privilegeMap.get(module.getId());

        if (privilege != null) {
            module.setViewRecordScope(privilege.getViewRecordScope());
            module.setViewTimeScope(privilege.getViewTimeScope());
            module.setCreateRecordScope(privilege.getCreateRecordScope());
            module.setCreateTimeScope(privilege.getCreateTimeScope());
            module.setUpdateRecordScope(privilege.getUpdateRecordScope());
            module.setUpdateTimeScope(privilege.getUpdateTimeScope());
            module.setDeleteRecordScope(privilege.getDeleteRecordScope());
            module.setDeleteTimeScope(privilege.getDeleteTimeScope());
        } else {
            if (module.getType() == ModuleType.MODULE || module.getType() == ModuleType.GROUP) {
                module.setViewRecordScope(null);
                module.setViewTimeScope(null);
                module.setCreateRecordScope(null);
                module.setCreateTimeScope(null);
                module.setUpdateRecordScope(null);
                module.setUpdateTimeScope(null);
                module.setDeleteRecordScope(null);
                module.setDeleteTimeScope(null);
            } else {
                module.setViewRecordScope(module.getViewRecordScope() != null ? module.getViewRecordScope() : RecordScope.NONE);
                module.setViewTimeScope(module.getViewTimeScope() != null ? module.getViewTimeScope() : TimeScope.ANY);
                module.setCreateRecordScope(module.getCreateRecordScope() != null ? module.getCreateRecordScope() : RecordScope.NONE);
                module.setCreateTimeScope(module.getCreateTimeScope() != null ? module.getCreateTimeScope() : TimeScope.ANY);
                module.setUpdateRecordScope(module.getUpdateRecordScope() != null ? module.getUpdateRecordScope() : RecordScope.NONE);
                module.setUpdateTimeScope(module.getUpdateTimeScope() != null ? module.getUpdateTimeScope() : TimeScope.ANY);
                module.setDeleteRecordScope(module.getDeleteRecordScope() != null ? module.getDeleteRecordScope() : RecordScope.NONE);
                module.setDeleteTimeScope(module.getDeleteTimeScope() != null ? module.getDeleteTimeScope() : TimeScope.ANY);
            }
        }

        if (module.getSubmenus() != null && !module.getSubmenus().isEmpty()) {
            List<RoleModuleDto> submenus = module.getSubmenus().stream()
                    .map(sub -> mapModuleWithPrivilege(sub, privilegeMap))
                    .toList();
            module.setSubmenus(submenus);
        }

        return module;
    }

    public List<RoleModuleDto> mapToRoleModules(List<ModuleDto> modules) {
        if (modules == null) return Collections.emptyList();

        return modules.stream()
                .map(this::mapSingleModule)
                .toList();
    }

    private RoleModuleDto mapSingleModule(ModuleDto module) {
        if (module == null) return null;
        return RoleModuleDto.builder()
                .id(module.getId())
                .name(module.getName())
                .type(module.getType())
                .viewRecordScope(module.getViewRecordScope())
                .viewTimeScope(module.getViewTimeScope())
                .createRecordScope(module.getCreateRecordScope())
                .createTimeScope(module.getCreateTimeScope())
                .updateRecordScope(module.getUpdateRecordScope())
                .updateTimeScope(module.getUpdateTimeScope())
                .deleteRecordScope(module.getDeleteRecordScope())
                .deleteTimeScope(module.getDeleteTimeScope())
                .fieldNames(module.getFieldNames())
                .submenus(mapToRoleModules(module.getSubmenus())) // recursive mapping
                .build();
    }

    public List<RoleModuleDto> getAllModules() {
        List<ModuleDto> modules = moduleService.getModuleTree(true, true);
        return mapToRoleModules(modules);
    }
    // ==== New scope-based API ====

    public record PrivilegeRule(RecordScope recordScope, TimeScope timeScope) {
    }

    public record PrivilegeRuleAndDocName(String docName, RecordScope recordScope, TimeScope timeScope) {
    }

    /**
     * Returns record/time scope rule for given action on a document for the current role.
     * If no row is found, defaults to NONE/ANY.
     */
    public PrivilegeRule getRule(String documentEnumName, Action action) {
        if (userService.currentRoleId() == null) return new PrivilegeRule(RecordScope.NONE, TimeScope.ANY);

        String[] cols = columnsFor(action);

        String sql = "select p." + cols[0] + ", p." + cols[1] +
                " from privileges p join modules m on m.id = p.module_document_id" +
                " where m.name = ? and p.role_id = ?";

        List<PrivilegeRule> result = jdbcTemplate.query(sql, (rs, rn) ->
                        new PrivilegeRule(RecordScope.valueOf(rs.getString(1)), TimeScope.valueOf(rs.getString(2))),
                documentEnumName, userService.currentRoleId());
        return result.isEmpty() ? new PrivilegeRule(RecordScope.ALL, TimeScope.ANY) : result.get(0);
    }

    public List<PrivilegeRuleAndDocName> getRules(String documentEnumName) {
        if (userService.currentRoleId() == null)
            return List.of(new PrivilegeRuleAndDocName("", RecordScope.NONE, TimeScope.ANY));

        return privilegeRepository
                .findByRoleId(userService.currentRoleId())
                .stream().map(res -> new PrivilegeRuleAndDocName(res.getModule().getName(), res.getViewRecordScope(), res.getViewTimeScope())).toList();

    }

    private String[] columnsFor(Action action) {
        return switch (action) {
            case VIEW -> new String[]{"view_record_scope", "view_time_scope"};
            case CREATE -> new String[]{"create_record_scope", "create_time_scope"};
            case UPDATE -> new String[]{"update_record_scope", "update_time_scope"};
            case DELETE -> new String[]{"delete_record_scope", "delete_time_scope"};
        };
    }

    /**
     * Convenience guards for create/update/delete if needed by callers
     */
    public void requireCreateAllowedOrThrow(String documentEnumName) {
        var rule = getRule(documentEnumName, Action.CREATE);
        if (rule.recordScope() == RecordScope.NONE) {
            throw new AccessDeniedException("Missing CREATE privilege on BO=" + documentEnumName);
        }
    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
}

