package vasp.backend.dto.stock.subGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.StockSubGroup;

import java.util.UUID;

public record StockSubGroupCreateDto (@NotEmptyOrNull UUID mainGroupId,
                                      @NotEmptyOrNull String name){

    public static StockSubGroup toEntity(StockSubGroupCreateDto dto){
            StockSubGroup entity = new StockSubGroup();
            entity.setName(dto.name());
            return entity;
    }
}
