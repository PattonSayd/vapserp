package vasp.backend.dto.stock;

import com.fasterxml.jackson.annotation.JsonInclude;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Builder;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.stock.barcode.StockBarcodePartialCreateDto;
import vasp.backend.dto.stock.stockPrice.StockPricePartialCreateDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehousePartialCreateDto;
import vasp.backend.dto.stock.unit.StockUnitPartialCreateDto;
import vasp.backend.entities.stock.Stock;
import vasp.backend.enums.stock.ProductType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Builder
public record StockCreateDto(
        @NotEmptyOrNull
        String name,
        @NotEmptyOrNull
        @Length(max = 50)
        String code,
        @Length(max = 50)
        String shortName,
        @Length(max = 50)
        String foreignName,
        UUID mainGroupId,      // → mainGroup.id
        UUID subGroupId,       // → subGroup.id
        UUID manufacturerId,        // → manufacturer.id
        UUID categoryId,
        UUID colorGroupId,
        UUID sizeGroupId,
        UUID brandId,
        UUID supplierId,
        /// Tax Table (18% , 8% , 5% , 0% ...)
        UUID taxId,
        UUID exciseTaxId,
        BigDecimal roadTax,
        UUID shelfId,
        /// FROM E-TAXES
        UUID eTaxId,
        @NotNull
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
        boolean oddOnly,
        boolean useExpiredDate,
        BigDecimal margin,
        Long minLevel,
        Long maxLevel,
        Boolean isDisabled,
        List<StockBarcodePartialCreateDto> barcodes,
        @Valid
        @NotNull
        @Size(min = 1, message = "stockUnits must contain at least one item")
        List<StockUnitPartialCreateDto> stockUnits,
        List<StockWarehousePartialCreateDto> warehouses,
        List<StockPricePartialCreateDto> prices
) {

    public static Stock toEntity(StockCreateDto dto) {
        Stock s = new Stock();
        s.setName(dto.name());
        s.setCode(dto.code());
        s.setETaxId(dto.taxId());
        s.setCanBelowZero(dto.canBelowZero());
        s.setWeightProduct(dto.weightProduct());
        s.setSerialNumberTracking(dto.serialNumberTracking());
        s.setTrackingPartialNumber(dto.trackingPartialNumber());
        s.setTrackingBySize(dto.trackingBySize());
        s.setTrackingByColor(dto.trackingByColor());
        s.setOddOnly(dto.oddOnly());
        s.setType(dto.type);
        s.setShortName(dto.shortName());
        s.setForeignName(dto.foreignName());
        s.setAvailableForOrder(dto.availableForOrder());
        s.setAvailableForSale(dto.availableForSale());
        s.setAvailableForPurchase(dto.availableForPurchase());
        s.setAvailableForReturn(dto.availableForReturn());
        s.setMinLevel(dto.minLevel());
        s.setMaxLevel(dto.maxLevel());
        s.setMargin(dto.margin());
        s.setDisabled(dto.isDisabled() != null ? dto.isDisabled() : false);
        s.setUseExpiredDate(dto.useExpiredDate);
        s.setRoadTax(dto.roadTax());
        return s;
    }
}
