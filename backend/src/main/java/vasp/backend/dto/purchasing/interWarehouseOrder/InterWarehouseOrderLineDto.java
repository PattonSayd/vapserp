package vasp.backend.dto.purchasing.interWarehouseOrder;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.InterWarehouseOrderLine;

import java.util.List;

public record InterWarehouseOrderLineDto(
        Integer lineNo,

        NamedRef product,

        Double quantity,

        NamedRef unit,

        Double unitPrice,

        Double amount,

        Double deliveredQuantity,

        String description,

        NamedRef purchaseRequest,

        Boolean isClosed,

        NamedRef closingReason,

        NamedRef project,

        NamedRef responsibilityCenter,
        List<NamedRef> colorList,
        List<NamedRef> sizeList
) {
    public static InterWarehouseOrderLineDto fromEntity(InterWarehouseOrderLine e, List<NamedRef> colorList,
                                                        List<NamedRef> sizeList) {
        return new InterWarehouseOrderLineDto(
                e.getLineNo(),
                e.getProduct() != null ? new NamedRef(e.getProduct().getId(), e.getProduct().getName()) : null,
                e.getQuantity(),
                e.getUnit() != null ? new NamedRef(e.getUnit().getId(), e.getUnit().getUnit().getCode()) : null,
                e.getUnitPrice(),
                e.getAmount(),
                e.getDeliveredQuantity(),
                e.getDescription(),
                e.getPurchaseRequest() != null ? new NamedRef(e.getPurchaseRequest().getId(), e.getPurchaseRequest().getDocumentSerial() + e.getPurchaseRequest().getDocumentNumber()) : null,
                e.getIsClosed(),
                e.getClosingReason() != null ? new NamedRef(e.getClosingReason().getId(), e.getClosingReason().getName()) : null,
                e.getProject() != null ? new NamedRef(e.getProject().getId(), e.getProject().getName()) : null,
                e.getResponsibilityCenter() != null ? new NamedRef(e.getResponsibilityCenter().getId(), e.getResponsibilityCenter().getName()) : null,
                colorList,
                sizeList
        );
    }
}
