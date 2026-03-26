package vasp.backend.dto.stock.unit;

import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.Unit;

import java.math.BigDecimal;
import java.util.UUID;

public record StockUnitPartialCreateDto(
                                       @NotEmptyOrNull
                                        UUID unitId,
                                        @OnlyPositiveNumber
                                        BigDecimal capacity,
                                        Boolean mainUnit,
                                        @OnlyPositiveNumber
                                        BigDecimal grossWeight,
                                        @OnlyPositiveNumber
                                        BigDecimal netWeight,
                                        @NotZeroPositiveNumber
                                        BigDecimal coefficient) {

     public static StockUnit toEntity(StockUnitPartialCreateDto incoming, Unit unit, Stock stock) {
         StockUnit sUnit = new StockUnit();
         sUnit.setGrossWeight(incoming.grossWeight);
         sUnit.setNetWeight(incoming.netWeight);
         sUnit.setCoefficient(incoming.coefficient);
         sUnit.setCapacity(incoming.capacity);
         sUnit.setMainUnit(incoming.mainUnit);
         sUnit.setUnit(unit);
         sUnit.setStock(stock);
         return sUnit;
     }

}