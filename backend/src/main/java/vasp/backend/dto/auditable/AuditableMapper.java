package vasp.backend.dto.auditable;

public final class AuditableMapper {

    private AuditableMapper() {}

    public static AuditableDtoImpl fromEntity(AuditableEntity entity) {
        if (entity == null) return null;

        return new AuditableDtoImpl(
                entity.deleted(),
                entity.getCreatedBy() != null ? entity.getCreatedBy().getId() : null,
                entity.getCreatedBy() != null ? entity.getCreatedBy().getUsername() : null
        );
    }
}