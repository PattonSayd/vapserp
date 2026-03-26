package vasp.backend.dto.movement.saleReturnWaybill;


import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record SaleReturnWaybillListDto(
        UUID id,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        StockDocumentType documentType,          // ENUM
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        Boolean isReturn,
        NamedRef account,
        NamedRef branch,
        AuditableDtoImpl auditable
) {

    public static SaleReturnWaybillListDto fromEntity(StockMovement view, BigDecimal totalAmount,
                                                      BigDecimal totalQuantity) {
        return new SaleReturnWaybillListDto(
                view.getId(),
                view.getDocumentSerial(),
                view.getDocumentNumber(),
                view.getExternalDocumentNumber(),
                view.getDocDate(),
                view.getExternalDocumentDate(),
                view.getDocumentType(),
                totalAmount,
                totalQuantity,
                view.isReturn(),
                view.getAccount() != null ? new NamedRef(view.getAccount().getId(), view.getAccount().getName()) : null,
                view.getBranch() != null ? new NamedRef(view.getBranch().getId(), view.getBranch().getName()) : null,
                AuditableMapper.fromEntity(view)
        );
    }


}
