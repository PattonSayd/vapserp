package vasp.backend.dto.purchasing.returnRequest;

import vasp.backend.dto.common.ColorLineResponseDto;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.common.SizeLineResponseDto;
import vasp.backend.entities.purchasing.PurchaseReturnRequestLine;

import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestLineDto(
        UUID id,
        NamedRef product,
        Double quantity,
        NamedRef unit,
        Double unitPrice,
        Double subTotal,
        Double discountAmount,
        Double expenseAmount,
        Double total,
        NamedRef priceType,
        Double returnedQuantity,
        String description,
        NamedRef currency,
        Double exchangeRate,
        NamedRef responsibilityCenter,
        NamedRef project,
        NamedRef batch,
        NamedRef responsiblePerson,
        NamedRef approverUser,
        Boolean isClosed,
        NamedRef closingReason
) {
    public static PurchaseReturnRequestLineDto fromEntity(PurchaseReturnRequestLine line) {
        return new PurchaseReturnRequestLineDto(
                line.getId(),
                line.getProduct() != null ? new NamedRef(line.getProduct().getId(), line.getProduct().getName()) : null,
                line.getQuantity(),
                line.getUnit() != null ? new NamedRef(line.getUnit().getId(), line.getUnit().getUnit().getCode()) : null,
                line.getUnitPrice(),
                line.getSubTotal(),
                line.getDiscountAmount(),
                line.getExpenseAmount(),
                line.getTotal(),
                line.getPriceType() != null ? new NamedRef(line.getPriceType().getId(), line.getPriceType().getName()) : null,
                line.getReturnedQuantity(),
                line.getDescription(),
                line.getCurrency() != null ? new NamedRef(line.getCurrency().getId(), line.getCurrency().getName()) : null,
                line.getExchangeRate(),
                line.getResponsibilityCenter() != null ? new NamedRef(line.getResponsibilityCenter().getId(), line.getResponsibilityCenter().getName()) : null,
                line.getProject() != null ? new NamedRef(line.getProject().getId(), line.getProject().getName()) : null,
                line.getBatch() != null ? new NamedRef(line.getBatch().getId(), line.getBatch().getCode()) : null,
                line.getResponsiblePerson() != null ? new NamedRef(line.getResponsiblePerson().getId(), line.getResponsiblePerson().getName()) : null,
                line.getApproverUser() != null ? new NamedRef(line.getApproverUser().getId(), line.getApproverUser().getFullName()) : null,
                line.getIsClosedFlag(),
                line.getClosingReason() != null ? new NamedRef(line.getClosingReason().getId(), line.getClosingReason().getName()) : null
        );
    }
}