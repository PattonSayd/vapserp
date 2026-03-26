package vasp.backend.dto.stock.mainGroup;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.StockMainGroup;

import java.util.UUID;

public record StockMainGroupDto(
        UUID id,
        String name,
        AuditableDtoImpl auditable
) {
    public static StockMainGroupDto fromEntity(StockMainGroup entity) {
        return new StockMainGroupDto(
                entity.getId(),
                entity.getName(),
                AuditableMapper.fromEntity(entity)
        );
    }

    public StockMainGroup toEntity() {
        StockMainGroup mg = new StockMainGroup();
        mg.setId(this.id());
        mg.setName(this.name());
        return mg;
    }
}
