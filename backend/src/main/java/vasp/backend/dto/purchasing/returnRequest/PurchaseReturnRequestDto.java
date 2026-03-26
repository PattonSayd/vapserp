package vasp.backend.dto.purchasing.returnRequest;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.PurchaseReturnRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestDto(

        UUID id,

        LocalDate date,

        LocalDate deliveryDate,

        String documentSerial,

        Long documentNumber,

        String externalDocNo,

        LocalDate externalDocDate,

        NamedRef supplier,

        NamedRef warehouse,

        List<PurchaseReturnRequestLineDto> lines,

        AuditableDtoImpl auditable
) {
    public static PurchaseReturnRequestDto fromEntity(PurchaseReturnRequest order, List<PurchaseReturnRequestLineDto> mappedDetails) {
        return new PurchaseReturnRequestDto(
                order.getId(),
                order.getDate(),
                order.getDeliveryDate(),
                order.getDocumentSerial(),
                order.getDocumentNumber(),
                order.getExternalDocNo(),
                order.getExternalDocDate(),
                order.getSupplier() != null ? new NamedRef(order.getSupplier().getId(), order.getSupplier().getName()) : null,
                order.getWarehouse() != null ? new NamedRef(order.getWarehouse().getId(), order.getWarehouse().getName()) : null,
                mappedDetails,
                AuditableMapper.fromEntity(order)
        );
    }
}