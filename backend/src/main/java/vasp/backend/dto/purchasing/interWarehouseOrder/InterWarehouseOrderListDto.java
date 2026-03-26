package vasp.backend.dto.purchasing.interWarehouseOrder;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.InterWarehouseOrder;

import java.time.LocalDate;
import java.util.UUID;

public record InterWarehouseOrderListDto(
        UUID id,

        LocalDate date,

        LocalDate deliveryDate,

        String documentSerial,

        Long documentNumber,

        String externalDocNo,

        LocalDate externalDocDate,

        NamedRef fromWarehouse,

        NamedRef toWarehouse,
        Double totalQuantity,
        Double totalAmount,
        AuditableDtoImpl auditable
) {
    public static InterWarehouseOrderListDto fromEntity(InterWarehouseOrder e, Double totalQuantity, Double totalAmount) {
        return new InterWarehouseOrderListDto(
                e.getId(),
                e.getDate(),
                e.getDeliveryDate(),
                e.getDocumentSerial(),
                e.getDocumentNumber(),
                e.getExternalDocNo(),
                e.getExternalDocDate(),
                e.getFromWarehouse() != null ? new NamedRef(e.getFromWarehouse().getId(), e.getFromWarehouse().getName()) : null,
                e.getToWarehouse() != null ? new NamedRef(e.getToWarehouse().getId(), e.getToWarehouse().getName()) : null,
                totalQuantity,
                totalAmount,
                AuditableMapper.fromEntity(e)
        );
    }
}
