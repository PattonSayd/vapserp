package vasp.backend.dto.purchasing.request;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.common.ColorLineResponseDto;
import vasp.backend.dto.common.NameIdCode;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.dto.common.SizeLineResponseDto;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.enums.purchasing.ItemtypeEnum;
import vasp.backend.service.base.ItemResolverService;

import javax.naming.Name;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@JsonFilter("PURCHASE_REQUEST_LINE_DEFINITION_CARD")
public record PurchaseRequestDetailsResponseDto(
        UUID id,
        int lineNumber,
        LocalDate deliveryDate,
        ItemtypeEnum itemType,
        NameIdCode item,
        NamedRef unitId,
        BigDecimal quantity,
        BigDecimal deliveredQuantity,
        NamedRef warehouseId,
        NamedRef responsibilityCenterId,
        NamedRef projectId,
        String description,
        NamedRef batchId,
        NamedRef requestedById,
        Boolean isConfirmed,
        NamedRef closingReasonId,
        NamedRef approverUserId,
        Boolean isClosed,
        List<SizeLineResponseDto> sizes,
        List<ColorLineResponseDto> colors
) {

    public static   PurchaseRequestDetailsResponseDto fromEntity(PurchaseRequestLine purchaseRequestLine,
                                                               List<SizeLineResponseDto> sizes ,
                                                               List<ColorLineResponseDto> colors,NameIdCode item ) {

        return new PurchaseRequestDetailsResponseDto(
                purchaseRequestLine.getId(),
                purchaseRequestLine.getLineNumber(),
                purchaseRequestLine.getDeliveryDate(),
                purchaseRequestLine.getItemType(),
                item,
                purchaseRequestLine.getUnit() != null ? new NamedRef(purchaseRequestLine.getUnit().getId(), purchaseRequestLine.getUnit().getCode()) : null,
                purchaseRequestLine.getQuantity(),
                purchaseRequestLine.getDeliveredQuantity(),
                purchaseRequestLine.getWarehouse() != null ? new NamedRef(purchaseRequestLine.getWarehouse().getId(),purchaseRequestLine.getWarehouse().getName()) : null,
                purchaseRequestLine.getResponsibilityCenterId() != null ? new NamedRef(purchaseRequestLine.getResponsibilityCenterId().getId(),purchaseRequestLine.getResponsibilityCenterId().getName()): null,
                purchaseRequestLine.getProject() != null ?new NamedRef( purchaseRequestLine.getProject().getId(), purchaseRequestLine.getProject().getName()) : null,
                purchaseRequestLine.getDescription(),
                purchaseRequestLine.getBatch() != null ? new NamedRef( purchaseRequestLine.getBatch().getId(), purchaseRequestLine.getBatch().getCode()) : null,
                purchaseRequestLine.getRequestedBy() != null ? new NamedRef(purchaseRequestLine.getRequestedBy().getId(),purchaseRequestLine.getRequestedBy().getName()) : null,
                purchaseRequestLine.getIsConfirmed(),
                purchaseRequestLine.getClosingReason() != null ? new NamedRef(purchaseRequestLine.getClosingReason().getId(),purchaseRequestLine.getClosingReason().getName()) : null,
                purchaseRequestLine.getApproverUser() != null ? new NamedRef(purchaseRequestLine.getApproverUser().getId(),purchaseRequestLine.getApproverUser().getFullName()) : null,
                purchaseRequestLine.getIsClosed(),
                sizes,
                colors);
    }
}