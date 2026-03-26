package vasp.backend.dto.purchasing.interWarehouseOrder;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.PartialColorCreateDto;
import vasp.backend.dto.movement.common.PartialSizeCreateDto;
import vasp.backend.entities.purchasing.InterWarehouseOrderLine;

import java.util.List;
import java.util.UUID;

public record InterWarehouseOrderLineCreateDto(
        @NotNull
        Integer lineNo,

        @NotEmptyOrNull
        UUID productId,

        @NotNull
        Double quantity,

        @NotEmptyOrNull
        UUID unitId,

        @NotNull
        Double unitPrice,

        @NotNull
        Double amount,

        Double deliveredQuantity,

        String description,

        UUID purchaseRequestId,

        Boolean isClosed,

        UUID closingReasonId,

        UUID projectId,

        UUID responsibilityCenterId,
        
        List<PartialSizeCreateDto> sizes,
        List<PartialColorCreateDto> colors
) {
    public static InterWarehouseOrderLine toEntity(InterWarehouseOrderLineCreateDto line) {

        InterWarehouseOrderLine entity = new InterWarehouseOrderLine();
        entity.setLineNo(line.lineNo());
        entity.setQuantity(line.quantity());
        entity.setUnitPrice(line.unitPrice());
        entity.setAmount(line.amount());
        entity.setDeliveredQuantity(line.deliveredQuantity());
        entity.setDescription(line.description());
        entity.setIsClosed(line.isClosed());
        return entity;
    }
}
