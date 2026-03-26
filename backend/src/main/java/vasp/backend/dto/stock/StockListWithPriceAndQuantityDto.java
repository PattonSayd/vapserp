package vasp.backend.dto.stock;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.stock.barcode.StockBarcodeDto;
import vasp.backend.dto.stock.image.StockImageDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehouseDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.dto.stock.unit.UnitDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.dto.warehouse.WarehouseDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.StockUnit;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.enums.stock.ProductType;

import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@JsonFilter("PRODUCT_DEFINITION_CARD")
public record StockListWithPriceAndQuantityDto(
        UUID id,
        String name,
        String code,
        String shortName,
        String foreignName,
        TaxDto taxes,
        TaxDto exciseTax,      // → mainGroup.id, mainGroup.name
        BigDecimal roadTax,      // → mainGroup.id, mainGroup.name
        ProductType type,       // → subGroup.id, subGroup.name
        Boolean canBelowZero,
        Boolean serialNumberTracking,
        Boolean partialNumberTracking,
        Boolean trackingByColor,
        Boolean trackingBySize,

        Boolean availableForOrder,
        Boolean availableForSale,
        Boolean availableForPurchase,
        Boolean availableForReturn,
        Boolean oddOnly,
        Boolean isDisabled,
        Long minLevel,
        Long maxLevel,
        List<StockUnitDto> stockUnitDtos,
        BigDecimal price,
        BigDecimal quantity,
        List<StockImageDto> images,
        List<StockWarehouseDto> warehouseDtos,
        AuditableDtoImpl auditable



) {
    public static StockListWithPriceAndQuantityDto fromEntity(Stock stc,
                                                                                                            BigDecimal price,
                                                                                                            BigDecimal quantity,
                                                                                                            List<StockUnitDto> units,
                                                                                                            List<StockImageDto> images,
                                                                                                            List<StockWarehouseDto> warehouses) {
        return new StockListWithPriceAndQuantityDto(
                stc.getId(),
                stc.getName(),
                stc.getCode(),
                stc.getShortName(),
                stc.getForeignName(),
                stc.getTax() != null ? TaxDto.fromEntity(stc.getTax()) : null,
                stc.getExciseTax() != null ? TaxDto.fromEntity(stc.getExciseTax()) : null,
                stc.getRoadTax(),
                stc.getType(),
                stc.isCanBelowZero(),
                stc.isSerialNumberTracking(),
                stc.isTrackingPartialNumber(),
                stc.isTrackingByColor(),
                stc.isTrackingBySize(),
                stc.isAvailableForOrder(),
                stc.isAvailableForSale(),
                stc.isAvailableForPurchase(),
                stc.isAvailableForReturn(),
                stc.isOddOnly(),
                stc.isDisabled(),
                stc.getMinLevel(),
                stc.getMaxLevel(),
                units,
                price,
                quantity,
                images,
                warehouses,
                AuditableMapper.fromEntity(stc)
            );
    }
}
