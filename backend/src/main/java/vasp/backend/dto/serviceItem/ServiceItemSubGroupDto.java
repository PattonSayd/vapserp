package vasp.backend.dto.serviceItem;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.productService.ServiceItemSubGroup;

import java.util.UUID;


public record ServiceItemSubGroupDto(NamedRef mainGroup, UUID id, String name,AuditableDtoImpl auditable){

    public static ServiceItemSubGroupDto fromEntity(ServiceItemSubGroup entity){
        return  new ServiceItemSubGroupDto(
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(),entity.getMainGroup().getName()) : null,
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity));
    }
}
