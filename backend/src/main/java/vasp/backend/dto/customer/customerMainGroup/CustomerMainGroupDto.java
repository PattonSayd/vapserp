package vasp.backend.dto.customer.customerMainGroup;


import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.customer.CustomerMainGroup;

import java.util.UUID;

@JsonFilter("CUSTOMER_MAIN_GROUP_DEFINITION_CARD")
public record CustomerMainGroupDto(
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {

    public static CustomerMainGroupDto fromEntity(CustomerMainGroup entity) {
        return new CustomerMainGroupDto(
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public static CustomerMainGroup toEntity(CustomerMainGroupDto customerMainGroupDto) {
        CustomerMainGroup mg = new CustomerMainGroup();
        mg.setId(customerMainGroupDto.id());
        mg.setName(customerMainGroupDto.name());
        return mg;
    }
}
