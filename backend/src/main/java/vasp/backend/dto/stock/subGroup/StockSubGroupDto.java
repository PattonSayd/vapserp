package vasp.backend.dto.stock.subGroup;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.stock.StockSubGroup;

import java.util.UUID;


@JsonFilter("SUB_GROUP_DEFINITION_CARD")
public record StockSubGroupDto(NamedRef stockMainGroup, UUID id,String name, AuditableDtoImpl auditable){

    public static StockSubGroupDto fromEntity(StockSubGroup entity){
        return  new StockSubGroupDto(
                entity.getMainGroup() != null ? new NamedRef(entity.getMainGroup().getId(),entity.getMainGroup().getName()) : null,
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity));
    }

    public static StockSubGroup toEntity(StockSubGroupDto entity){
       StockSubGroup  subGroup = new StockSubGroup();
       subGroup.setName(entity.name());
       return subGroup;
    }
}
