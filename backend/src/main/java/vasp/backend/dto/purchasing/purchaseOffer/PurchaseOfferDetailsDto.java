package vasp.backend.dto.purchasing.purchaseOffer;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOfferLine;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseOfferDetailsDto(
    Integer lineNumber,
    LocalDate deliveryDate,
    NamedRef deliveryType,
    ItemtypeEnum itemType,
    NamedRef itemId,
    NamedRef unitId,
    BigDecimal quantity,
    BigDecimal vatAmount,
    BigDecimal unitPrice,
    BigDecimal subTotal,
    BigDecimal discount,
    BigDecimal promotionAmount,
    BigDecimal giftAmount,
    NamedRef vatTypeId,
    NamedRef exciseTaxTypeId,
    BigDecimal exciseTaxAmount,
    BigDecimal roadTaxAmount,
    NamedRef omvTaxType,
    BigDecimal omvTaxAmount,
    BigDecimal netAmount,
    BigDecimal exchangeRate,
    NamedRef currencyType,
    NamedRef projectId,
    NamedRef responsibilityCenterId,
    NamedRef responsiblePerson,
    String description,
    NamedRef purchaseRequestId,
    Boolean isConfirmed,
    NamedRef approverUserId,
    Boolean isClosed,

    List<PartialSizeCreateDto> sizes,
    List<PartialColorCreateDto> colors
) {
    public static PurchaseOfferLine fromDto(PurchaseOffer purchaseOffer, PurchaseOfferDetailsDto dto) {
        PurchaseOfferLine entity = new PurchaseOfferLine();
        // Parent relation
        entity.setPurchaseOffer(purchaseOffer);
        // ✔ Simple non-UUID fields
        entity.setLineNumber(dto.lineNumber());
        entity.setDeliveryDate(dto.deliveryDate());
        entity.setItemType(dto.itemType());
        entity.setQuantity(dto.quantity());
        entity.setVatAmount(dto.vatAmount());
        entity.setUnitPrice(dto.unitPrice());
        entity.setSubTotal(dto.subTotal());
        entity.setDiscount(dto.discount());
        entity.setPromotionAmount(dto.promotionAmount());
        entity.setGiftAmount(dto.giftAmount());
        entity.setExciseTaxAmount(dto.exciseTaxAmount());
        entity.setRoadTaxAmount(dto.roadTaxAmount());
        entity.setOmvTaxAmount(dto.omvTaxAmount());
        entity.setNetAmount(dto.netAmount());
        entity.setExchangeRate(dto.exchangeRate());
        entity.setDescription(dto.description());
        entity.setConfirmed(dto.isConfirmed());
        entity.setClosed(dto.isClosed());
        return entity;
    }
}
