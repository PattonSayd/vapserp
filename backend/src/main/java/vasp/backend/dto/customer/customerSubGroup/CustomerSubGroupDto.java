package vasp.backend.dto.customer.customerSubGroup;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.customer.customerMainGroup.CustomerMainGroupDto;
import vasp.backend.entities.customer.CustomerSubGroup;

import java.util.UUID;

@JsonFilter("CUSTOMER_SUB_GROUP_DEFINITION_CARD")
public record CustomerSubGroupDto(
        NamedRef mainGroup,
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {

    public static CustomerSubGroupDto fromEntity(CustomerSubGroup entity) {
        return new CustomerSubGroupDto(
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(), entity.getMainGroup().getName()) : null,
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public static CustomerSubGroup toEntity(CustomerSubGroupDto customerSubGroupDto) {
        CustomerSubGroup sg = new CustomerSubGroup();
        sg.setId(customerSubGroupDto.id());
        sg.setName(customerSubGroupDto.name());
        sg.setMainGroup(
                customerSubGroupDto.mainGroup() != null
                        ? CustomerMainGroupDto.toEntity(
                        new CustomerMainGroupDto(customerSubGroupDto.mainGroup().id(), customerSubGroupDto.mainGroup().name(), customerSubGroupDto.auditable()))
                        : null);
        return sg;
    }
}
