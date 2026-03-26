package vasp.backend.dto.movement.warehouseTransfer;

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
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.movement.StockDocumentType;
import vasp.backend.enums.movement.StockMovementType;
import vasp.backend.enums.movement.StockTransactionType;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Builder
public record WarehouseTransferDetailsCreateDto(@Min(1)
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
                                                String lineDescription,
                                                UUID batchId,
                                                List<UUID> serialNumbers,
                                                List<PartialSizeCreateDto> sizes,
                                                List<PartialColorCreateDto> colors

) implements BaseMovementLineFields {
    public static StockMovementLine toEntity(
                                            Warehouse from, Warehouse toWarehouse,
                                            WarehouseTransferDetailsCreateDto detail,
                                             StockMovement stockMovement,
                                             BaseMovementMapper mapper) {

        StockMovementLine movementLine = mapper.mapSharedLineFields(detail, stockMovement,from,toWarehouse);
        movementLine.setTransactionType(StockTransactionType.TRANSFER);
        movementLine.setMovementType(StockMovementType.TRANSFER);
        movementLine.setDocumentType(StockDocumentType.INTER_WAREHOUSE_DISPATCH_VOUCHER);
        return movementLine;
    }
}
