package vasp.backend.dto.movement.productTransferSlip;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record ProductTransferSlipListDto(
        UUID id,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        StockDocumentType documentType,          // ENUM
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        NamedRef warehouse,
        AuditableDtoImpl auditable
) {
    public static ProductTransferSlipListDto fromEntity(StockMovement movement, StockMovementLine movementLine, BigDecimal totalAmount,
                                                        BigDecimal totalQuantity) {
        return new ProductTransferSlipListDto(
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
                AuditableMapper.fromEntity(movement)
        );
    }
}
