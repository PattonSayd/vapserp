package vasp.backend.service;

import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.User;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.TimeScope;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;

import java.time.DayOfWeek;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.UUID;

/**
 * Factory for security-related {@link Specification} instances.
 * <p>
 * Produces JPA Criteria {@code Specification}s that restrict query results according to a
 * {@link RecordScope} and {@link TimeScope}.
 * </p>
 */
public final class SecuritySpecifications {

    private SecuritySpecifications() {}

    public static <T > Specification<T> forScope(
            UUID userId,
            PrivilegeService. PrivilegeRule rule,
            UserService userService

    ) {
        return (root, query, cb) -> {
            // --- Record scope predicate ---
            var scopePredicate = switch (rule.recordScope()) {
                case ALL -> cb.conjunction(); // allow ALL
                case NONE -> cb.disjunction(); // allow NONE
                case OWN -> cb.equal(root.get("createdBy"), userId);
                case OWN_GROUP -> {
                    UUID roleId = userService.currentRoleId();
                    if (roleId == null) yield cb.disjunction();

                    var memberIds = userService.findAllByRoleId(roleId)
                            .stream().map(User::getId).toList();
                    if (memberIds.isEmpty()) yield cb.disjunction();

                    yield root.get("createdBy").in(memberIds);
                }
                default -> cb.conjunction();
            };

            // --- Time scope predicate ---
            Predicate timePredicate = cb.conjunction(); // default: no restriction
            if (rule.timeScope() != null) {
                LocalDate today = LocalDate.now();
                switch (rule.timeScope()) {
                    case TODAY -> {
                        Instant start = today.atStartOfDay(ZoneId.systemDefault()).toInstant();
                        Instant end = today.plusDays(1).atStartOfDay(ZoneId.systemDefault()).toInstant();
                        timePredicate = cb.between(root.get("createdAt"), start, end);
                    }
                    case THIS_WEEK -> {
                        LocalDate monday = today.with(DayOfWeek.MONDAY);
                        LocalDate sunday = today.with(DayOfWeek.SUNDAY);
                        Instant start = monday.atStartOfDay(ZoneId.systemDefault()).toInstant();
                        Instant end = sunday.plusDays(1).atStartOfDay(ZoneId.systemDefault()).toInstant();
                        timePredicate = cb.between(root.get("createdAt"), start, end);
                    }
                    case THIS_MONTH -> {
                        LocalDate firstDay = today.withDayOfMonth(1);
                        LocalDate firstNextMonth = firstDay.plusMonths(1);
                        Instant start = firstDay.atStartOfDay(ZoneId.systemDefault()).toInstant();
                        Instant end = firstNextMonth.atStartOfDay(ZoneId.systemDefault()).toInstant();
                        timePredicate = cb.between(root.get("createdAt"), start, end);
                    }
                    default -> timePredicate = cb.conjunction();
                }
            }
            // record scope + time scope
            return cb.and(scopePredicate, timePredicate);
        };
    }
}
