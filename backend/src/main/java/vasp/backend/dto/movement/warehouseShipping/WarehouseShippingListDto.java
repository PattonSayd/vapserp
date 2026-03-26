package vasp.backend.dto.movement.warehouseShipping;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record WarehouseShippingListDto(
        UUID id,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        StockDocumentType documentType,          // ENUM
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        NamedRef fromWarehouse,
        NamedRef toWarehouse,
        NamedRef shippingWarehouse,
        AuditableDtoImpl auditable
) {
    public static WarehouseShippingListDto fromEntity(StockMovement movement, StockMovementLine movementLine, BigDecimal totalAmount,
                                                      BigDecimal totalQuantity) {
        return new WarehouseShippingListDto(
                movement.getId(),
                movement.getDocumentSerial(),
                movement.getDocumentNumber(),
                movement.getExternalDocumentNumber(),
                movement.getDocDate(),
                movement.getExternalDocumentDate(),
                movement.getDocumentType(),
                totalAmount,
                totalQuantity,
                movementLine != null && movementLine.getFromWarehouse() != null ? new NamedRef(movementLine.getFromWarehouse().getId(), movementLine.getFromWarehouse().getName()) : null,
                movementLine != null && movementLine.getToWarehouse() != null ? new NamedRef(movementLine.getToWarehouse().getId(), movementLine.getToWarehouse().getName()) : null,
                movementLine != null && movementLine.getShippingWarehouse() != null ? new NamedRef(movementLine.getShippingWarehouse().getId(), movementLine.getShippingWarehouse().getName()) : null,
                AuditableMapper.fromEntity(movement)
        );
    }
}
