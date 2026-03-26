package vasp.backend.service.security;

import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.security.TimeScope;

import java.time.*;
import java.util.function.Predicate;

public final class TimeUtils {
    private TimeUtils() {}

    // Public helpers with default system zone
    public static Instant[] computeTimeWindow(TimeScope scope) {
        return computeTimeWindow(scope, ZoneId.systemDefault());
    }

    public static <T extends BaseEntity> Predicate<T> timePredicate(TimeScope scope) {
        return timePredicate(scope, ZoneId.systemDefault());
    }

    // Zone-aware variants
    public static Instant[] computeTimeWindow(TimeScope scope, ZoneId zone) {
        if (scope == TimeScope.ANY) return null;
        switch (scope) {
            case TODAY -> {
                LocalDate today = LocalDate.now(zone);
                Instant start = today.atStartOfDay(zone).toInstant();
                Instant end = today.plusDays(1).atStartOfDay(zone).toInstant();
                return new Instant[]{start, end};
            }
            case THIS_WEEK -> {
                LocalDate today = LocalDate.now(zone);
                LocalDate startD = today.with(DayOfWeek.MONDAY);
                LocalDate endD = startD.plusDays(7);
                Instant start = startD.atStartOfDay(zone).toInstant();
                Instant end = endD.atStartOfDay(zone).toInstant();
                return new Instant[]{start, end};
            }
            case THIS_MONTH -> {
                YearMonth ym = YearMonth.now(zone);
                LocalDate startD = ym.atDay(1);
                LocalDate endD = ym.plusMonths(1).atDay(1);
                Instant start = startD.atStartOfDay(zone).toInstant();
                Instant end = endD.atStartOfDay(zone).toInstant();
                return new Instant[]{start, end};
            }
            case ANY -> { return null; }
        }
        return null;
    }

    public static <T extends BaseEntity> Predicate<T> timePredicate(TimeScope scope, ZoneId zone) {
        if (scope == TimeScope.ANY) return e -> true;
        return e -> {
            Instant ts = e.getCreatedAt();
            if (ts == null) return false;
            ZonedDateTime zdt = ts.atZone(zone);
            return switch (scope) {
                case TODAY -> {
                    LocalDate today = LocalDate.now(zone);
                    yield zdt.toLocalDate().isEqual(today);
                }
                case THIS_WEEK -> {
                    LocalDate today = LocalDate.now(zone);
                    DayOfWeek first = DayOfWeek.MONDAY;
                    LocalDate start = today.with(first);
                    LocalDate end = start.plusDays(7);
                    LocalDate d = zdt.toLocalDate();
                    yield !d.isBefore(start) && d.isBefore(end);
                }
                case THIS_MONTH -> {
                    YearMonth ym = YearMonth.now(zone);
                    LocalDate start = ym.atDay(1);
                    LocalDate end = ym.plusMonths(1).atDay(1);
                    LocalDate d = zdt.toLocalDate();
                    yield !d.isBefore(start) && d.isBefore(end);
                }
                case ANY -> true;
            };
        };
    }
}
