package vasp.backend.dto.movement.productTransferSlip;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record ProductTransferSlipDto(
        UUID id,
        NamedRef movementGroup1,
        NamedRef movementGroup2,
        NamedRef movementGroup3,
        StockDocumentType documentType,          // ENUM
        Boolean isReturn,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        List<ProductTransferSlipDetailsDto> details,
        AuditableDtoImpl auditable
) {
    public static ProductTransferSlipDto fromEntity(StockMovement stockMovement, List<ProductTransferSlipDetailsDto> details, BigDecimal totalAmount, BigDecimal totalQuantity) {
        return new ProductTransferSlipDto(
                stockMovement.getId(),
                stockMovement.getMovementGroupCode1() != null ? new NamedRef(stockMovement.getMovementGroupCode1().getId(), stockMovement.getMovementGroupCode1().getName()) : null,
                stockMovement.getMovementGroupCode2() != null ? new NamedRef(stockMovement.getMovementGroupCode2().getId(), stockMovement.getMovementGroupCode2().getName()) : null,
                stockMovement.getMovementGroupCode3() != null ? new NamedRef(stockMovement.getMovementGroupCode3().getId(), stockMovement.getMovementGroupCode3().getName()) : null,
                stockMovement.getDocumentType() != null ? stockMovement.getDocumentType() : null,
                stockMovement.isReturn(),
                stockMovement.getDocumentSerial(),
                stockMovement.getDocumentNumber(),
                stockMovement.getExternalDocumentNumber(),
                stockMovement.getDocDate(),
                stockMovement.getExternalDocumentDate(),
                totalAmount,
                totalQuantity,
                details,
                AuditableMapper.fromEntity(stockMovement)
        );
    }
}
