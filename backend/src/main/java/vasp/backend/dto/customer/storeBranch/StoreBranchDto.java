package vasp.backend.dto.customer.storeBranch;

import com.fasterxml.jackson.annotation.JsonFilter;
import jakarta.annotation.Nullable;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

@JsonFilter("STORE_BRANCH_DEFINITION_CARD")
public record StoreBranchDto(
        UUID id,
        String code,
        String name,
        String tin,
        @Nullable NamedRef representative,
        @Nullable NamedRef region,
        NamedRef customer,
        AuditableDtoImpl auditable
) {

    public static StoreBranchDto fromEntity(StoreBranch entity) {
        return new StoreBranchDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getTin(),
                entity.getRepresentative() != null ? new NamedRef(entity.getRepresentative().getId(), entity.getRepresentative().getName()) : null,
                entity.getRegion() != null ? new NamedRef(entity.getRegion().getId(), entity.getRegion().getName()) : null,
                entity.getCustomer() != null ? new NamedRef(entity.getCustomer().getId(), entity.getCustomer().getName()) : null,
                AuditableMapper.fromEntity(entity)
        );
    }
}
