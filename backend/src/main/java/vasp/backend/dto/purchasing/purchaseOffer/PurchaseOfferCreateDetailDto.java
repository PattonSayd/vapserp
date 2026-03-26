package vasp.backend.dto.purchasing.purchaseOffer;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOfferLine;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseOfferCreateDetailDto(
    @Min(1)
    Integer lineNumber,
    @JsonFormat(pattern = "yyyy-MM-dd")
    @NotNull
    LocalDate deliveryDate,
    UUID deliveryType,
    @NotNull
    @Schema(description = "Type of the item", example = "0" ,type = "integer", allowableValues = {"STOCK (0)","SERVICE (1)", "EXPENSE (2)", "FIXED_ASSET (3)"})
    ItemtypeEnum itemType,
    @NotEmptyOrNull
    @Schema(description = "UUID of the item")
    UUID itemId,
    @NotEmptyOrNull
    UUID unitId,
    @NotZeroPositiveNumber
    BigDecimal quantity,
    @OnlyPositiveNumber
    BigDecimal vatAmount,
    @OnlyPositiveNumber
    BigDecimal unitPrice,
    @OnlyPositiveNumber
    BigDecimal subTotal,
    @OnlyPositiveNumber
    BigDecimal discount,
    @OnlyPositiveNumber
    BigDecimal promotionAmount,
    @OnlyPositiveNumber
    BigDecimal giftAmount,
    @NotNull
    UUID vatTypeId,
    @NotNull
    UUID exciseTaxTypeId,
    @OnlyPositiveNumber
    BigDecimal exciseTaxAmount,
    @OnlyPositiveNumber
    BigDecimal roadTaxAmount,
    @NotNull
    UUID omvTaxType,
    @OnlyPositiveNumber
    BigDecimal omvTaxAmount,
    @OnlyPositiveNumber
    BigDecimal netAmount,
    BigDecimal exchangeRate,
    @NotNull
    UUID currencyType,
    UUID projectId,
    UUID responsibilityCenterId,
    UUID responsiblePerson,
    String description,
    UUID purchaseRequestId,
    Boolean isConfirmed,
    UUID approverUserId,
    Boolean isClosed,

    List<PartialSizeCreateDto> sizes,
    List<PartialColorCreateDto> colors
) {
    public static PurchaseOfferLine fromDto(PurchaseOffer purchaseOffer, PurchaseOfferCreateDetailDto dto) {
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
