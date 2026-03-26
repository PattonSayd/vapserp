package vasp.backend.dto.serviceItem;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.productService.ServiceItem;

import java.util.UUID;


public record ServiceItemDto(UUID id,
                             String name,
                             String foreignName,
                             String taxCode,
                             Boolean isDisabled,
                             NamedRef tax,
                             NamedRef mainGroup,
                             NamedRef subGroup,
                             NamedRef unit,
                             NamedRef accounting,
                             AuditableDtoImpl auditable){

    public static ServiceItemDto fromEntity(ServiceItem entity) {
        return  new ServiceItemDto(
                entity.getId(),
                entity.getName(),
                entity.getForeignName(),
                entity.getTaxCode(),
                entity.isDisabled(),
                entity.getTax() != null ? new NamedRef(entity.getTax().getId(),entity.getTax().getName()) : null,
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(),entity.getMainGroup().getName()) : null,
                entity.getSubGroup() != null ? new NamedRef(entity.getSubGroup().getId(),entity.getSubGroup().getName()) : null,
                entity.getUnit() != null ? new NamedRef(entity.getUnit().getId(),entity.getUnit().getCode()) : null,
                entity.getAccountingAccount() != null ? new NamedRef(entity.getAccountingAccount().getId(),entity.getAccountingAccount().getName()) : null,
                AuditableMapper.fromEntity(entity));
    }
}
