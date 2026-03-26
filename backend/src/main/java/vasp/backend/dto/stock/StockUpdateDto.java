package vasp.backend.dto.stock;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import org.hibernate.validator.constraints.Length;
import org.openapitools.jackson.nullable.JsonNullable;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.stock.barcode.StockBarcodeUpdateDto;
import vasp.backend.dto.stock.stockPrice.StockPriceUpdateDto;
import vasp.backend.dto.stock.stockWarehouse.StockWarehouseUpdateDto;
import vasp.backend.dto.stock.unit.StockUnitUpdateDto;
import vasp.backend.enums.stock.ProductType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@JsonInclude(JsonInclude.Include.NON_NULL)
public record StockUpdateDto(
        @Schema(type = "string", description = "stock name")
        @NotEmptyOrNull
        JsonNullable<String> name,
        @Schema(type = "string", description = "stock code")
        JsonNullable<String> code,
        @Schema(type = "string", description = "short name of stock")
        @Length(max = 50)
        JsonNullable<String> shortName,
        @Schema(type = "string", description = "short foreign name of stock", name = "foreignName")
        @Length(max = 200)
        JsonNullable<String> foreignName,
        @Schema(type = "UUID", name = "mainGroupId", description = "main group of stock")
        JsonNullable<UUID> mainGroupId,      // → mainGroup.id
        @Schema(type = "UUID", name = "subGroupId", description = "sub group of stock")
        JsonNullable<UUID> subGroupId,       // → subGroup.id
        @Schema(type = "UUID", name = "manufacturerId", description = "manufacturerId of stock")
        JsonNullable<UUID> manufacturerId,        // → manufacturer.id
        @Schema(type = "UUID", name = "categoryId", description = "categoryId of stock")
        JsonNullable<UUID> categoryId,
        @Schema(type = "UUID", name = "colorGroupId", description = "colorGroupId of stock")
        JsonNullable<UUID> colorGroupId,
        @Schema(type = "UUID", name = "sizeGroupId", description = "sizeGroupId of stock")
        JsonNullable<UUID> sizeGroupId,
        @Schema(type = "UUID", name = "brandId", description = "brandId of stock")
        JsonNullable<UUID> brandId,
        @Schema(type = "UUID", name = "supplierId", description = "supplier Id of stock")
        JsonNullable<UUID> supplierId,
        /// Tax Table (18% , 8% , 5% , 0% ...)
        @Schema(type = "UUID", name = "taxId", description = "taxId Id of stock")
        JsonNullable<UUID> taxId,
        @Schema(type = "UUID", name = "exciseTaxId", description = "exciseTaxId Id of stock")
        JsonNullable<UUID> exciseTaxId,
        @Schema(type = "number", name = "roadTax", description = "road tax of stock")
        @OnlyPositiveNumber
        JsonNullable<BigDecimal> roadTax,
        @Schema(type = "UUID", name = "shelfId", description = "shelf Id of stock")
        JsonNullable<UUID> shelfId,
        /// FROM E-TAXES
        @Schema(type = "UUID", name = "eTaxId", description = "eTaxId Id of stock")
        JsonNullable<UUID> eTaxId,
        @Schema(
                description = "Product type (enum as integer). Possible values: " +
                        "0=INVOICE_PRODUCT, 1=INTERNAL_USE_PRODUCT, 2=UNSTORED_SEMI_FINISHED_PRODUCT, ...",
                type = "integer",
                example = "0"
        )
        JsonNullable<ProductType> type,

        @Schema(type = "boolean", name = "canBelowZero", description = "The quantity can go below zero")
        JsonNullable<Boolean> canBelowZero,
        @Schema(type = "boolean", name = "weightProduct", description = "The product is a weight product")
        JsonNullable<Boolean> weightProduct,
        @Schema(type = "boolean", name = "serialNumberTracking", description = "The product has serial number tracking")
        JsonNullable<Boolean> serialNumberTracking,
        @Schema(type = "boolean", name = "trackingPartialNumber", description = "The product has partial number tracking")
        JsonNullable<Boolean> trackingPartialNumber,
        @Schema(type = "boolean", name = "trackingByColor", description = "The product has color tracking")
        JsonNullable<Boolean> trackingByColor,
        @Schema(type = "boolean", name = "trackingBySize", description = "The product has size tracking")
        JsonNullable<Boolean> trackingBySize,
        @Schema(type = "boolean", name = "availableForOrder", description = "The product is available for order")
        JsonNullable<Boolean> availableForOrder,
        @Schema(type = "boolean", name = "availableForSale", description = "The product is available for sale")
        JsonNullable<Boolean> availableForSale,
        @Schema(type = "boolean", name = "availableForPurchase", description = "The product is available for purchase")
        JsonNullable<Boolean> availableForPurchase,
        @Schema(type = "boolean", name = "availableForReturn", description = "The product is available for return")
        JsonNullable<Boolean> availableForReturn,
        @Schema(type = "boolean", name = "oddOnly", description = "The product is odd only")
        JsonNullable<Boolean> oddOnly,
        @Schema(type = "boolean", name = "useExpiredDate", description = "The product use expired date")
        JsonNullable<Boolean> useExpiredDate,
        @Schema(type = "number", name = "margin", description = "The product margin")
        @OnlyPositiveNumber
        JsonNullable<BigDecimal> margin,
        @Schema(type = "number", name = "minLevel", description = "The product minimum level")
        JsonNullable<Long> minLevel,
        @Schema(type = "number", name = "maxLevel", description = "The product maximum level")
        JsonNullable<Long> maxLevel,
        @Schema(type = "boolean", name = "isDisabled", description = "The product is disabled")
        JsonNullable<Boolean> isDisabled,
        @Schema(type = "array", name = "barcodes", description = "The product barcodes")
        List<JsonPatchRequest<StockBarcodeUpdateDto>> barcodes,
        @Schema(type = "array", name = "stockUnits", description = "The product stock units")
        List<JsonPatchRequest<StockUnitUpdateDto>> stockUnits,
        @Schema(type = "array", name = "warehouses", description = "The product warehouses")
        List<JsonPatchRequest<StockWarehouseUpdateDto>> warehouses,
        @Schema(type = "array", name = "prices", description = "The product prices")
        @JsonProperty("prices")
        List<JsonPatchRequest<StockPriceUpdateDto>> prices
) {

}
