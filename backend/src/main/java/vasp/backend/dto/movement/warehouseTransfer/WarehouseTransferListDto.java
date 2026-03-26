package vasp.backend.dto.movement.warehouseTransfer;


import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.entities.movement.StockMovementLine;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;

public record WarehouseTransferListDto(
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
        AuditableDtoImpl auditable
) {

    public static WarehouseTransferListDto fromEntity(StockMovement view, StockMovementLine movementLine, BigDecimal totalAmount,
                                                      BigDecimal totalQuantity) {
        return new WarehouseTransferListDto(view.getDocumentSerial(),
                view.getDocumentNumber(),
                view.getExternalDocumentNumber(),
                view.getDocDate(),
                view.getExternalDocumentDate(),
                view.getDocumentType(),
                totalAmount,
                totalQuantity,
                movementLine != null && movementLine.getFromWarehouse() != null ? new NamedRef(movementLine.getFromWarehouse().getId(), movementLine.getFromWarehouse().getName()) : null,
                movementLine != null && movementLine.getToWarehouse() != null ? new NamedRef(movementLine.getToWarehouse().getId(), movementLine.getToWarehouse().getName()) : null,
                AuditableMapper.fromEntity(view)
        );
    }


}
