package vasp.backend.dto.purchasing.returnRequest;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.purchasing.PurchaseReturnRequestLine;

import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestLineCreateDto(

        @NotEmptyOrNull
        UUID productId,

        @NotNull
        Double quantity,

        @NotEmptyOrNull
        UUID unitId,

        @NotNull
        Double unitPrice,

        @NotNull
        Double subTotal,

        @NotNull
        Double discountAmount,

        @NotNull
        Double expenseAmount,

        @NotNull
        Double total,

        UUID priceTypeId,

        @NotNull
        Double returnedQuantity,

        String description,

        @NotEmptyOrNull
        UUID currencyId,

        @NotNull
        Double exchangeRate,

        UUID responsibilityCenterId,

        UUID projectId,

        UUID batchId,

        UUID responsiblePersonId,

        UUID approverUserId,

        Boolean isClosedFlag,

        UUID closingReasonId,
        List<PartialSizeCreateDto> sizes,
        List<PartialColorCreateDto> colors
) {
    public static PurchaseReturnRequestLine toEntity(PurchaseReturnRequestLineCreateDto detail) {
        PurchaseReturnRequestLine e = new PurchaseReturnRequestLine();
        e.setQuantity(detail.quantity());
        e.setUnitPrice(detail.unitPrice());
        e.setSubTotal(detail.subTotal());
        e.setDiscountAmount(detail.discountAmount());
        e.setExpenseAmount(detail.expenseAmount());
        e.setTotal(detail.subTotal());
        e.setReturnedQuantity(detail.returnedQuantity());
        e.setDescription(detail.description());
        e.setExchangeRate(detail.exchangeRate());
        e.setIsClosedFlag(detail.isClosedFlag());
        return e;
    }
}