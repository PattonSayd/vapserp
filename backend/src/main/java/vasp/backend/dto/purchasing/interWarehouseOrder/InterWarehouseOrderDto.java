package vasp.backend.dto.purchasing.interWarehouseOrder;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.InterWarehouseOrder;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record InterWarehouseOrderDto(

        UUID id,

        LocalDate date,

        LocalDate deliveryDate,

        String documentSerial,

        Long documentNumber,

        String externalDocNo,

        LocalDate externalDocDate,

        NamedRef fromWarehouse,

        NamedRef toWarehouse,

        List<InterWarehouseOrderLineDto> lines,

        AuditableDtoImpl auditable
) {

    public static InterWarehouseOrderDto fromEntity(InterWarehouseOrder e, List<InterWarehouseOrderLineDto> lines) {
        return new InterWarehouseOrderDto(
                e.getId(),
                e.getDate(),
                e.getDeliveryDate(),
                e.getDocumentSerial(),
                e.getDocumentNumber(),
                e.getExternalDocNo(),
                e.getExternalDocDate(),
                e.getFromWarehouse() != null ? new NamedRef(e.getFromWarehouse().getId(), e.getFromWarehouse().getName()) : null,
                e.getToWarehouse() != null ? new NamedRef(e.getToWarehouse().getId(), e.getToWarehouse().getName()) : null,
                lines,
                AuditableMapper.fromEntity(e)
        );
    }
}
