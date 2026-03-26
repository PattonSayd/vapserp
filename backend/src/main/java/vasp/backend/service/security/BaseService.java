package vasp.backend.service.security;

import io.micrometer.common.lang.Nullable;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.security.access.AccessDeniedException;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.User;
import vasp.backend.entities.security.Action;
import vasp.backend.repositories.security.BaseRepository;
import vasp.backend.service.SecuritySpecifications;

import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

import static org.springframework.data.jpa.domain.Specification.where;

/**
 * Base service class providing generic CRUD operations for entities.
 *
 * @param <T> Entity type extending BaseEntity
 * @param <R> Repository type extending BaseRepository
 */
@RequiredArgsConstructor
public abstract class BaseService<T extends BaseEntity, R extends BaseRepository<T>> {

    protected final R repository;
    private final PrivilegeService privilegeService;
    private final UserService userService;

    protected abstract String businessOperation();

    // ---------- Security spec builder ----------
    protected final Specification<T> securitySpec() {
        PrivilegeService.PrivilegeRule rule = privilegeService.getRule(businessOperation(), Action.VIEW);
        var uid  = userService.currentUserId();
        return SecuritySpecifications.forScope(uid, rule, userService);
    }

    protected final <P> Specification<P> documentSecurity(Class<P> entityType) {
        PrivilegeService.PrivilegeRule rule = privilegeService.getRule(businessOperation(), Action.VIEW);
        var uid = userService.currentUserId();
        return SecuritySpecifications.forScope(uid, rule, userService);
    }


    protected final Specification<T> byId(UUID id) {
        return (root, query, cb) -> cb.equal(root.get("id"), id);
    }
    // ==== Read ====

    protected final List<T> findAllSecuredList(@Nullable Specification<T> extra) {
        return repository.findAll(where(securitySpec()).and(extra));
    }

    protected final Page<T> findAllSecuredPage(@Nullable Specification<T> extra, Pageable page) {
        return repository.findAll(where(securitySpec()).and(extra),page);
    }

    /** Find by id with security + optional extra spec */
    protected final Optional<T> findByIdSecured(UUID id, @Nullable Specification<T> filterSpecification) {
        Specification<T> spec = where(securitySpec()).and(filterSpecification).and(byId(id));
        return repository.findOne(spec);
    }

    /** Find by id with security + optional extra spec */
    protected final Optional<T> findBySpecification( @Nullable Specification<T> filterSpecification) {
        Specification<T> spec = where(securitySpec()).and(filterSpecification);
        return repository.findOne(spec);
    }
    // ==== Create ====
    /**
     * Persist entity after enforcing CAN_CREATE privilege for the given business operation.
     */
    protected final T saveWithCreatePrivilege(String boName, T entity) {
        privilegeService.requireCreateAllowedOrThrow(boName);
        return repository.save(entity);
    }

    // ==== Update ====

    /**
     * Update existing entity after enforcing scoped update privileges for the given business operation.
     */
    protected final Optional<T> updateWithPrivilege(String boName, UUID id, Consumer<T> updater) {
        return repository.findById(id)
                .map(existingEntity -> {
                    if (!canModifyEntity(boName, Action.UPDATE, existingEntity)) {
                        throw new AccessDeniedException("Missing update privilege on BO=" + boName);
                    }
                    updater.accept(existingEntity);
                    return repository.save(existingEntity);
                });
    }

    /**
     * Delete entity after enforcing scoped delete privileges for the given business operation.
     */
    protected final boolean deleteWithPrivilege(String boName, UUID id) {
        return repository.findById(id)
                .map(existingEntity -> {
                    if (!canModifyEntity(boName, Action.DELETE, existingEntity)) {
                        throw new AccessDeniedException("Missing delete privilege on BO=" + boName);
                    }
                    repository.deleteById(id);
                    return true;
                })
                .orElse(false);
    }

    // ==== Modify permission helpers ====
    protected boolean canModifyEntity(String boName, Action action, T entity) {
        var rule = privilegeService.getRule(boName, action);
        if (!TimeUtils.timePredicate(rule.timeScope()).test(entity)) return false;

        return switch (rule.recordScope()) {
            case ALL -> true;
            case OWN_GROUP -> {
                UUID roleId = userService.currentRoleId();
                var userIds = roleId == null ? List.<UUID>of() : userService.findAllByRoleId(roleId).stream()
                        .map(User::getId).toList();
                yield entity.getCreatedBy() != null && userIds.contains(entity.getCreatedBy());
            }
            case OWN -> Objects.equals(entity.getCreatedBy(), userService.currentUserId());
            case NONE -> false;
        };
    }

    // time helpers moved to TimeUtils
}