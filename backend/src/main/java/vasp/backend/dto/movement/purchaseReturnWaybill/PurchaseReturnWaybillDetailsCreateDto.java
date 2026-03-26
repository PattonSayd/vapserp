package vasp.backend.dto.movement.purchaseReturnWaybill;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import vasp.backend.annotations.number.NotNullInteger;
import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.BaseMovementLineFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseReturnWaybillDetailsCreateDto(@Min(1)
                                                    @NotNullInteger
                                                    Integer lineNumber,
                                                    @NotEmptyOrNull
                                                    UUID productId,
                                                    @Min(1)
                                                    @NotNull
                                                    BigDecimal quantity,
                                                    @NotEmptyOrNull
                                                    UUID stockUnitId,
                                                    @OnlyPositiveNumber
                                                    BigDecimal unitPrice,
                                                    @OnlyPositiveNumber
                                                    BigDecimal subTotal,
                                                    @OnlyPositiveNumber
                                                    BigDecimal netAmount,
                                                    UUID responsibilityCenterId,
                                                    UUID projectId,
                                                    @NotEmptyOrNull
                                                    UUID fromWarehouseId,

                                                    @OnlyPositiveNumber
                                                    BigDecimal discountAmount,
                                                    @OnlyPositiveNumber
                                                    BigDecimal promotionAmount,
                                                    @OnlyPositiveNumber
                                                    BigDecimal giftAmount,
                                                    @NotNull
                                                    UUID vatTypeId,
                                                    @OnlyPositiveNumber
                                                    BigDecimal vatAmount,
                                                    @NotNull
                                                    UUID exciseTaxTypeId,
                                                    @OnlyPositiveNumber
                                                    BigDecimal exciseTaxAmount,
                                                    @OnlyPositiveNumber
                                                    BigDecimal roadTaxAmount,
                                                    @NotNull
                                                    UUID omvTaxTypeId,
                                                    @OnlyPositiveNumber
                                                    BigDecimal omvTaxAmount,
                                                    BigDecimal netWeight,
                                                    UUID priceTypeId,
                                                    UUID salesPersonId,

                                                    String lineDescription,
                                                    UUID batchId,

                                                    List<UUID> serialNumbers,
                                                    List<PartialSizeCreateDto> sizes,
                                                    List<PartialColorCreateDto> colors

) implements BaseMovementLineFields {
    public static StockMovementLine toEntity(PurchaseReturnWaybillDetailsCreateDto detail, StockMovement stockMovement, BaseMovementMapper mapper) {
        StockMovementLine movementLine = mapper.mapSharedLineFields(detail, stockMovement);
        movementLine.setMovementType(StockMovementType.OUTBOUND);
        movementLine.setDocumentType(StockDocumentType.GOODS_DISPATCH_NOTE);
        movementLine.setDiscountAmount(detail.discountAmount());
        movementLine.setPromotionAmount(detail.promotionAmount());
        movementLine.setGiftAmount(detail.giftAmount());
        movementLine.setVatAmount(detail.vatAmount());
        movementLine.setExciseTaxAmount(detail.exciseTaxAmount());
        movementLine.setRoadTaxAmount(detail.roadTaxAmount());
        movementLine.setOmvTaxAmount(detail.omvTaxAmount());
        movementLine.setNetWeight(detail.netWeight());
        return movementLine;
    }
}
