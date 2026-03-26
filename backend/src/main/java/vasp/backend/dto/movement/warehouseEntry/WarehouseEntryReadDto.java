package vasp.backend.dto.movement.warehouseEntry;

import com.fasterxml.jackson.annotation.JsonFormat;
import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.movement.StockMovement;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record WarehouseEntryReadDto(
        UUID id,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate documentDate,
        String documentSerial,
        Long documentNumber,
        String externalDocumentNumber,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate externalDocumentDate,
        NamedRef movementGroup1,
        NamedRef movementGroup2,
        NamedRef movementGroup3,
        List<WarehouseEntryDetailsReadDto> details,
        BigDecimal totalQuantity,
        BigDecimal totalAmount,
        AuditableDtoImpl auditable
) {
    public static WarehouseEntryReadDto fromEntity(StockMovement movement,
                                                   List<WarehouseEntryDetailsReadDto> details,
                                                   BigDecimal totalQuantity,
                                                   BigDecimal totalAmount) {
        return new WarehouseEntryReadDto(
                movement.getId(),
                movement.getDocDate(),
                movement.getDocumentSerial(),
                movement.getDocumentNumber(),
                movement.getExternalDocumentNumber(),
                movement.getExternalDocumentDate(),
                movement.getMovementGroupCode1() != null ? new NamedRef(movement.getMovementGroupCode1().getId(), movement.getMovementGroupCode1().getName()) : null,
                movement.getMovementGroupCode2() != null ? new NamedRef(movement.getMovementGroupCode2().getId(), movement.getMovementGroupCode2().getName()) : null,
                movement.getMovementGroupCode3() != null ? new NamedRef(movement.getMovementGroupCode3().getId(), movement.getMovementGroupCode3().getName()) : null,
                details,
                totalQuantity,
                totalAmount,
                AuditableMapper.fromEntity(movement)
        );
    }
}
