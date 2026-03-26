package vasp.backend.dto.movement.warehouseShipping;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseShippingDto(
        UUID id,
        NamedRef movementGroup1,
        NamedRef movementGroup2,
        NamedRef movementGroup3,
        StockDocumentType documentType,          // ENUM
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        NamedRef fromWarehouse,
        NamedRef toWarehouse,
        NamedRef shippingWarehouse,
        List<WarehouseShippingDetailsDto> details,
        AuditableDtoImpl auditable
) {
    public static WarehouseShippingDto fromEntity(StockMovement stockMovement, List<WarehouseShippingDetailsDto> details, BigDecimal totalAmount, BigDecimal totalQuantity) {
        return new WarehouseShippingDto(
                stockMovement.getId(),
                stockMovement.getMovementGroupCode1() != null ? new NamedRef(stockMovement.getMovementGroupCode1().getId(), stockMovement.getMovementGroupCode1().getName()) : null,
                stockMovement.getMovementGroupCode2() != null ? new NamedRef(stockMovement.getMovementGroupCode2().getId(), stockMovement.getMovementGroupCode2().getName()) : null,
                stockMovement.getMovementGroupCode3() != null ? new NamedRef(stockMovement.getMovementGroupCode3().getId(), stockMovement.getMovementGroupCode3().getName()) : null,
                stockMovement.getDocumentType() != null ? stockMovement.getDocumentType() : null,
                stockMovement.getDocumentSerial(),
                stockMovement.getDocumentNumber(),
                stockMovement.getExternalDocumentNumber(),
                stockMovement.getDocDate(),
                stockMovement.getExternalDocumentDate(),
                totalAmount,
                totalQuantity,
                details != null && !details.isEmpty() && details.getFirst().fromWarehouse() != null ? new NamedRef(details.getFirst().fromWarehouse().id(), details.getFirst().fromWarehouse().name()) : null,
                details != null && !details.isEmpty() && details.getFirst().toWarehouse() != null ? new NamedRef(details.getFirst().toWarehouse().id(), details.getFirst().toWarehouse().name()) : null,
                details != null && !details.isEmpty() && details.getFirst().shippingWarehouse() != null ? new NamedRef(details.getFirst().shippingWarehouse().id(), details.getFirst().shippingWarehouse().name()) : null,
                details,
                AuditableMapper.fromEntity(stockMovement)
        );
    }
}
