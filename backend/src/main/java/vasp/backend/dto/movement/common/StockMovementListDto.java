package vasp.backend.dto.movement.common;


import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockDocumentType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record StockMovementListDto(
        UUID docId,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        LocalDate documentDate,
        LocalDate externalDocumentDate,
        StockDocumentType documentType,          // ENUM
        BigDecimal totalAmount,
        BigDecimal totalQuantity,
        AuditableDtoImpl auditable
) {

    public static StockMovementListDto fromEntity(StockMovement entity,BigDecimal totalAmount,BigDecimal totalQuantity) {
        return new StockMovementListDto(
                entity.getId(),
                entity.getDocumentSerial(),
                entity.getDocumentNumber(),
                entity.getExternalDocumentNumber(),
                entity.getDocDate(),
                entity.getExternalDocumentDate(),
                entity.getDocumentType(),
                totalAmount,
                totalQuantity,
                AuditableMapper.fromEntity(entity)
        );
    }


}
