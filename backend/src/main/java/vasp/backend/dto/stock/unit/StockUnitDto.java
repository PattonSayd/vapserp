package vasp.backend.dto.stock.unit;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;

import java.math.BigDecimal;
import java.util.UUID;

public record StockUnitDto(UUID id,
                           UUID stockId,
                           UUID unitId,
                           String unitCode,
                           BigDecimal capacity,
                           Boolean mainUnit,
                           BigDecimal grossWeight,
                           BigDecimal netWeight,
                           BigDecimal coefficient,
                           AuditableDtoImpl auditable) {

     public static StockUnitDto fromEntity(StockUnit stockUnit) {
        return new StockUnitDto(
                stockUnit.getId(),
                stockUnit.getStock() != null ? stockUnit.getStock().getId() : null,
                stockUnit.getUnit() != null ? stockUnit.getUnit().getId() : null,
                stockUnit.getUnit() != null ? stockUnit.getUnit().getCode() : null,
                stockUnit.getCapacity() != null ? stockUnit.getCapacity() : null,
                stockUnit.getMainUnit() != null ? stockUnit.getMainUnit() : null,
                stockUnit.getGrossWeight() != null ? stockUnit.getGrossWeight() : null,
                stockUnit.getNetWeight() != null ? stockUnit.getNetWeight() : null,
                stockUnit.getCoefficient() != null ? stockUnit.getCoefficient() : null,
                AuditableMapper.fromEntity(stockUnit)
        );
     }

    public static StockUnit  toEntity(StockUnitDto stockUnitDto,Stock stock) {
        StockUnit stockUnit = new StockUnit();
        stockUnit.setId(stockUnitDto.id());
        stockUnit.setCapacity(stockUnitDto.capacity());
        stockUnit.setMainUnit(stockUnitDto.mainUnit());
        stockUnit.setGrossWeight(stockUnitDto.grossWeight());
        stockUnit.setNetWeight(stockUnitDto.netWeight());
        stockUnit.setCoefficient(stockUnitDto.coefficient());
        stockUnit.setStock(stock);
        return stockUnit;
     }


}
