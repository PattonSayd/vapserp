package vasp.backend.dto.customer.storeBranch;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.customer.StoreBranch;

import java.util.UUID;

public record StoreBranchCreateDto(
        @NotNull
        @Size(max = 20)
        String code,
        @NotEmptyOrNull
        @Size(max = 150)
        String name,
        @Size(max = 20)
        String tin,
        UUID representativeId,
        UUID regionId,
        UUID customerId
) {

    public static StoreBranchCreateDto fromEntity(StoreBranch entity) {
        return new StoreBranchCreateDto(
                entity.getCode(),
                entity.getName(),
                entity.getTin(),
                entity.getRepresentative() != null ? entity.getRepresentative().getId() : null,
                entity.getRegion() != null ? entity.getRegion().getId() : null,
                entity.getCustomer() != null ? entity.getCustomer().getId() : null
        );
    }


    public static StoreBranch toEntity(StoreBranchCreateDto dto) {
        StoreBranch entity = new StoreBranch();
        entity.setCode(dto.code());
        entity.setName(dto.name());
        entity.setTin(dto.tin());
        return entity;
    }
}
