package vasp.backend.dto.movement.purchaseReturnWaybill;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.AccountType;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseReturnWaybillDto(
        UUID uuid,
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
        AccountType accountType,          // ENUM
        NamedRef account,
        NamedRef branch,
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        NamedRef toWarehouse,
        List<PurchaseReturnWaybillDetailsDto> details,
        AuditableDtoImpl auditable
) {
    public static PurchaseReturnWaybillDto fromEntity(StockMovement stockMovement,
                                                                                            List<PurchaseReturnWaybillDetailsDto> details,
                                                                                            BigDecimal totalAmount,
                                                                                            BigDecimal totalQuantity) {
        return new PurchaseReturnWaybillDto(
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
                stockMovement.getAccountType() != null ? stockMovement.getAccountType() : null,
                stockMovement.getAccount() != null ? new NamedRef(stockMovement.getAccount().getId(), stockMovement.getAccount().getName()) : null,
                stockMovement.getBranch() != null ? new NamedRef(stockMovement.getBranch().getId(), stockMovement.getBranch().getName()) : null,
                totalAmount,
                totalQuantity,
                details != null && !details.isEmpty() && details.getFirst().toWarehouse() != null ? new NamedRef(details.getFirst().toWarehouse().id(), details.getFirst().toWarehouse().name()) : null,
                details,
                AuditableMapper.fromEntity(stockMovement)
        );
    }
}
