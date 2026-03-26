package vasp.backend.dto.stock.unit;

import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.entities.stock.StockUnit;

import java.math.BigDecimal;
import java.util.UUID;

public record StockUnitCreateDto(UUID stockId,
                                 UUID unitId,
                                 String unitCode,
                                 @OnlyPositiveNumber
                                 BigDecimal capacity,
                                 Boolean mainUnit,
                                 @OnlyPositiveNumber
                                 BigDecimal grossWeight,
                                 @OnlyPositiveNumber
                                 BigDecimal netWeight,
                                 @NotZeroPositiveNumber
                                 BigDecimal coefficient) {

     public static StockUnitCreateDto fromEntity(StockUnit stockUnit) {
        return new StockUnitCreateDto(
                stockUnit.getStock() != null ? stockUnit.getStock().getId() : null,
                stockUnit.getUnit() != null ? stockUnit.getUnit().getId() : null,
                stockUnit.getUnit() != null ? stockUnit.getUnit().getCode() : null,
                stockUnit.getCapacity() != null ? stockUnit.getCapacity() : null,
                stockUnit.getMainUnit() != null ? stockUnit.getMainUnit() : null,
                stockUnit.getGrossWeight() != null ? stockUnit.getGrossWeight() : null,
                stockUnit.getNetWeight() != null ? stockUnit.getNetWeight() : null,
                stockUnit.getCoefficient() != null ? stockUnit.getCoefficient() : null
        );

}}
