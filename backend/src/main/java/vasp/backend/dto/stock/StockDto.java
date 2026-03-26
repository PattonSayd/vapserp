package vasp.backend.dto.stock;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.stock.serialNumber.SerialNumberDto;
import vasp.backend.dto.tax.TaxDto;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.stock.barcode.StockBarcodeDto;
import vasp.backend.dto.stock.image.StockImageDto;
import vasp.backend.dto.stock.shelf.ShelfDto;
import vasp.backend.dto.stock.stockPrice.StockPriceDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehouseDto;
import vasp.backend.dto.stock.unit.StockUnitDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.stock.ProductType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@JsonFilter("PRODUCT_DEFINITION_CARD")
public record StockDto(
        UUID id,
        String name,
        String code,
        String shortName,
        String foreignName,
        NamedRef mainGroup,      // → mainGroup.id, mainGroup.name
        NamedRef subGroup,       // → subGroup.id, subGroup.name
        NamedRef manufacturer,   // → manufacturer.id, manufacturer.name
        NamedRef category,   // → manufacturer.id, manufacturer.name
        NamedRef colorGroup,   // → manufacturer.id, manufacturer.name
        NamedRef sizeGroup,   // → manufacturer.id, manufacturer.name
        NamedRef supplier,
        NamedRef brand,   // → manufacturer.id, manufacturer.name
        ShelfDto shelf,
        TaxDto tax,                   // → tax.id, tax.name, tax.taxValue,
        TaxDto exciseTax,                   // → tax.id, tax.name, tax.taxValue,
        BigDecimal roadTax,
        UUID eTaxId,
        ProductType type,
        boolean canBelowZero,
        boolean weightProduct,
        boolean serialNumberTracking,
        boolean trackingPartialNumber,
        boolean trackingByColor,
        boolean trackingBySize,
        boolean availableForOrder,
        boolean availableForSale,
        boolean availableForPurchase,
        boolean availableForReturn,
        boolean isDisabled,
        Boolean oddOnly,
        Long minLevel,
        Long maxLevel,
        BigDecimal margin,
        List<StockUnitDto> units,
        List<StockBarcodeDto> barcodes,
        List<StockWarehouseDto> warehouses,
        List<StockPriceDto> prices,
        List<StockImageDto> images,
        List<SerialNumberDto> serialNumbers,
        AuditableDtoImpl auditable


) {
    public static StockDto fromEntity(Stock stc, List<StockUnitDto> units, List<StockBarcodeDto> barcodes, List<StockWarehouseDto> warehouses, List<StockPriceDto> prices, List<StockImageDto> images, List<SerialNumberDto> serialNumbers) {
        return new StockDto(
                stc.getId(),
                stc.getName(),
                stc.getCode(),
                stc.getShortName(),
                stc.getForeignName(),
                stc.getMainGroup() != null ? new NamedRef(stc.getMainGroup().getId(), stc.getMainGroup().getName()) : null,
                stc.getSubGroup() != null ? new NamedRef(stc.getSubGroup().getId(), stc.getSubGroup().getName()) : null,
                stc.getManufacturer() != null ? new NamedRef(stc.getManufacturer().getId(), stc.getManufacturer().getName()) : null,
                stc.getCategory() != null ? new NamedRef(stc.getCategory().getId(), stc.getCategory().getName()) : null,
                stc.getColorGroup() != null ? new NamedRef(stc.getColorGroup().getId(), stc.getColorGroup().getName()) : null,
                stc.getSizeGroup() != null ? new NamedRef(stc.getSizeGroup().getId(), stc.getSizeGroup().getName()) : null,
                stc.getSupplier() != null ? new NamedRef(stc.getSupplier().getId(), stc.getSupplier().getName()) : null,
                stc.getBrand() != null ? new NamedRef(stc.getBrand().getId(), stc.getBrand().getName()) : null,
                stc.getShelf() != null ? ShelfDto.fromEntity(stc.getShelf()) : null,
                stc.getTax() != null ? TaxDto.fromEntity(stc.getTax()) : null,
                stc.getExciseTax() != null ? TaxDto.fromEntity(stc.getExciseTax()) : null,
                stc.getRoadTax(),
                stc.getETaxId(),
                stc.getType(),
                stc.isCanBelowZero(),
                stc.isWeightProduct(),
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
                stc.getMargin(),
                units,
                barcodes,
                warehouses,
                prices,
                images,
                serialNumbers,
                AuditableMapper.fromEntity(stc)
        );
    }
}
