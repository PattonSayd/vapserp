package vasp.backend.dto.movement.purchaseWaybill;

import vasp.backend.dto.common.NameIdCode;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.movement.StockMovementLine;

import java.math.BigDecimal;
import java.util.List;

public record PurchaseWaybillDetailsDto(
        Integer lineNumber,
        NameIdCode product,
        BigDecimal quantity,
        NamedRef stockUnit,
        BigDecimal unitPrice,
        BigDecimal subTotal,
        BigDecimal netAmount,
        NamedRef responsibilityCenter,
        NamedRef project,
        NamedRef toWarehouse,
        BigDecimal discountAmount,
        BigDecimal promotionAmount,
        BigDecimal giftAmount,
        NamedRef vatType,
        BigDecimal vatAmount,
        NamedRef exciseTaxType,
        BigDecimal exciseTaxAmount,
        BigDecimal roadTaxAmount,
        NamedRef omvTaxType,
        BigDecimal omvTaxAmount,
        BigDecimal costPrice,
        BigDecimal netWeight,
        NamedRef priceType,
        NamedRef salesPerson,
        String description,
        NamedRef batch,
        List<NamedRef> serialNumberList,
        List<NamedRef> sizeList,
        List<NamedRef> colorList
) {


    public static PurchaseWaybillDetailsDto fromEntity(StockMovementLine movement,   List<NamedRef> colors,
                                                       List<NamedRef> sizes,
                                                       List<NamedRef> serials) {
        return new PurchaseWaybillDetailsDto(
                movement.getLineNumber(),
                movement.getStock() != null ? new NameIdCode(movement.getStock().getId(), movement.getStock().getCode(),movement.getStock().getName()) : null,
                movement.getQuantity(),
                movement.getUnit() != null && movement.getUnit().getUnit() != null ? new NamedRef(movement.getUnit().getId(), movement.getUnit().getUnit().getCode()) : null,
                movement.getUnitPrice(),
                movement.getSubTotal(),
                movement.getNetAmount(),
                movement.getResponsibilityCenter() != null ? new NamedRef(movement.getResponsibilityCenter().getId(), movement.getResponsibilityCenter().getName()) : null,
                movement.getProject() != null ? new NamedRef(movement.getProject().getId(), movement.getProject().getName()) : null,
                movement.getToWarehouse() != null ? new NamedRef(movement.getToWarehouse().getId(), movement.getToWarehouse().getName()) : null,
                movement.getDiscountAmount(),
                movement.getPromotionAmount(),
                movement.getGiftAmount(),
                movement.getVatType() != null ? new NamedRef(movement.getVatType().getId(), movement.getVatType().getName()) : null,
                movement.getVatAmount(),
                movement.getExciseTaxType() != null ? new NamedRef(movement.getExciseTaxType().getId(), movement.getExciseTaxType().getName()) : null,
                movement.getExciseTaxAmount(),
                movement.getRoadTaxAmount(),
                movement.getOmvTaxType() != null ? new NamedRef(movement.getOmvTaxType().getId(), movement.getOmvTaxType().getName()) : null,
                movement.getOmvTaxAmount(),
                movement.getCostPrice(),
                movement.getNetWeight(),
                movement.getPriceType() != null ? new NamedRef(movement.getPriceType().getId(), movement.getPriceType().getName()) : null,
                movement.getSalesPerson() != null ? new NamedRef(movement.getSalesPerson().getId(), movement.getSalesPerson().getName()) : null,
                movement.getLineDescription(),
                movement.getBatch() != null ? new NamedRef(movement.getBatch().getId(), movement.getBatch().getCode()) : null,
                List.of(), // Serial Numbers - to be implemented
                List.of(), // Sizes - to be implemented
                List.of()  // Colors - to be implemented
        );
    }
}
