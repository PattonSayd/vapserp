package vasp.backend.service.security;

import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.FieldPermissionDto;
import vasp.backend.entities.security.FieldPermission;
import vasp.backend.entities.security.Role;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.repositories.security.FieldPermissionRepository;
import vasp.backend.service.HQLQueryBuilder;
import vasp.backend.util.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class FieldPermissionService {
    private final FieldPermissionRepository fieldPermissionRepository;
    private final JdbcTemplate jdbcTemplate;
    private final HQLQueryBuilder queryBuilder;
    private final UserService userService;
    private final EntityManager entityManager;

    @Cacheable("field_based_permission")
    public List<FieldPermissionDto> getAll() {
        String hqlQuery = queryBuilder.select()
                .fields("fp.doc_name", "fp.field_name", "fp.view as canView", "fp.edit as canEdit", "fp.role_id as RoleId")
                .from("field_permission", "fp")
                .build();

        return jdbcTemplate.query(hqlQuery, fieldPermissionRowMapper());
    }

    @CacheEvict(value = "field_based_permission", allEntries = true)
    @Transactional
    public List<FieldPermissionDto> createOrUpdatePermissions(List<FieldPermissionDto> dtos) {

        if (dtos == null || dtos.isEmpty()) {
            log.warn("No FieldPermissions provided for createOrUpdate.");
            return Collections.emptyList();
        }

        Set<String> docNames = dtos.stream()
                .map(FieldPermissionDto::docName)
                .map(name -> StringUtils.normalizeRequired("docName", name))
                .collect(Collectors.toSet());

        Set<String> fieldNames = dtos.stream()
                .map(FieldPermissionDto::fieldName)
                .collect(Collectors.toSet());

        List<FieldPermission> existingPermissions =
                fieldPermissionRepository.findByDocNameInAndFieldNameIn(docNames, fieldNames);

        Map<String, FieldPermission> existingMap = existingPermissions.stream()
                .collect(Collectors.toMap(
                        p -> p.getDocName() + "_" + p.getFieldName(),
                        p -> p
                ));

        List<FieldPermission> toSave = new ArrayList<>();

        for (FieldPermissionDto dto : dtos) {
            String normalizedDocName = StringUtils.normalizeRequired("docName", dto.docName());

            findByName(dto.docName());
            String key = normalizedDocName + "_" + dto.fieldName();
            FieldPermission permission;

            if (existingMap.containsKey(key)) {
                // if exists, update it
                permission = existingMap.get(key);

                // only update if there are changes
                boolean changed = false;
                if (permission.isEdit() != dto.canEdit()) {
                    permission.setEdit(dto.canEdit());
                    changed = true;
                }
                if (permission.isView() != dto.canView()) {
                    permission.setView(dto.canView());
                    changed = true;
                }
                if (!permission.getRoleRef().getId().equals(dto.roleId())) {
                    permission.setRoleRef(ref(Role.class, dto.roleId()));
                    changed = true;
                }

                if (changed) {
                    log.info("Updating FieldPermission for doc='{}', field='{}', id={}",
                            normalizedDocName, dto.fieldName(), permission.getId());
                }

            } else {
                // ✅ if not exists, create new
                permission = new FieldPermission();
                permission.setDocName(normalizedDocName);
                permission.setFieldName(dto.fieldName());
                permission.setEdit(dto.canEdit());
                permission.setView(dto.canView());
                permission.setRoleRef(ref(Role.class, dto.roleId()));

                log.info("Creating new FieldPermission for doc='{}', field='{}'", normalizedDocName, dto.fieldName());
            }

            toSave.add(permission);
        }

        List<FieldPermission> saved = fieldPermissionRepository.saveAll(toSave);

        for (FieldPermission p : saved) {
            if (p.getId() == null) {
                throw new IllegalStateException("Failed to persist FieldPermission for doc=" + p.getDocName() +
                        " field=" + p.getFieldName());
            }
        }

        log.info("{} FieldPermission(s) created or updated successfully.", saved.size());

        return saved.stream()
                .map(FieldPermissionDto::toDto)
                .toList();
    }


    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }


    public ModuleItemEnum findByName(String name) {
        for (ModuleItemEnum item : ModuleItemEnum.values()) {
            if (item.name().equals(name)) {
                return item;
            }
        }
        throw new IllegalStateException("No enum constant with name " + name);
    }

    private RowMapper<FieldPermissionDto> fieldPermissionRowMapper() {
        return (rs, rowNum) -> new FieldPermissionDto(
                rs.getString("doc_name"),
                rs.getString("field_name"),
                rs.getBoolean("canView"),
                rs.getBoolean("canEdit"),
                rs.getObject("RoleId", UUID.class)
        );
    }

    /**
     * Get normalized set of field names that are viewable for the role within a document.
     */
    @Cacheable(cacheNames = "field_based_permission", key = "#docName + '|' + #roleId")
    public Set<String> getHiddenFieldsForRole(String docName, UUID roleId) {

        String normalizedDoc = StringUtils.normalizeRequired("docName", docName);
        String sql = "select fp.field_name from field_permission fp where fp.doc_name = ? and fp.role_id = ? and fp.view = false ";
        List<String> fields = jdbcTemplate.query(sql, (rs, rowNum) -> rs.getString(1), normalizedDoc, roleId);
        return fields.stream()
                .map(f -> f)
                .collect(Collectors.toSet());
    }


}
