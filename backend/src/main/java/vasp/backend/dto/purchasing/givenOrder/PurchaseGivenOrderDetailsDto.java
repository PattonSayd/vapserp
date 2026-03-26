package vasp.backend.dto.purchasing.givenOrder;

import com.fasterxml.jackson.annotation.JsonFilter;
import vasp.backend.dto.common.ColorLineResponseDto;
import vasp.backend.dto.common.SizeLineResponseDto;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrderDetail;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequestLine;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseGivenOrderDetailsDto(
        UUID id,
        LocalDate deliveryDate,
        int lineNumber,
        ItemtypeEnum itemType,
        UUID itemId,
        UUID unitId,
        BigDecimal quantity,
        BigDecimal deliveredQuantity,
        UUID warehouseId,
        UUID responsibilityCenterId,
        UUID projectId,
        String description,
        UUID batchId,
        UUID requestedById,
        Boolean isConfirmed,
        UUID closingReasonId,
        UUID approverUserId,
        Boolean isClosed,
        List<SizeLineResponseDto> sizes,
        List<ColorLineResponseDto> colors
) {

//    public static PurchaseGivenOrderDetailsDto fromEntity(PurchaseGivenOrderDetail purchaseRequestLine, List<SizeLineResponseDto> sizes , List<ColorLineResponseDto> colors ) {
//        return new PurchaseGivenOrderDetailsDto(
//                purchaseRequestLine.getId(),
//                purchaseRequestLine.getDeliveryDate(),
//                purchaseRequestLine.getLineNumber())''
//    }
}