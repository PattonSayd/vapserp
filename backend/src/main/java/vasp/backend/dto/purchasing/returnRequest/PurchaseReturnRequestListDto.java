package vasp.backend.dto.purchasing.returnRequest;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.PurchaseReturnRequest;

import java.time.LocalDate;
import java.util.UUID;

public record PurchaseReturnRequestListDto(
        UUID id,
        LocalDate date,
        LocalDate deliveryDate,
        String documentSerial,
        Long documentNumber,
        String externalDocNo,
        LocalDate externalDocDate,
        NamedRef supplier,
        NamedRef warehouse,
        Double subTotal,
        Double totalQuantity,
        Double total,

        AuditableDtoImpl auditable
) {
    public static PurchaseReturnRequestListDto fromEntity(PurchaseReturnRequest m,
                                                          double totalQuantity,
                                                          double subTotal,
                                                          double total) {
        return new PurchaseReturnRequestListDto(
                m.getId(),
                m.getDate(),
                m.getDeliveryDate(),
                m.getDocumentSerial(),
                m.getDocumentNumber(),
                m.getExternalDocNo(),
                m.getExternalDocDate(),
                m.getSupplier() != null ? new NamedRef(m.getSupplier().getId(), m.getSupplier().getName()) : null,
                m.getWarehouse() != null ? new NamedRef(m.getWarehouse().getId(), m.getWarehouse().getName()) : null,
                subTotal,
                totalQuantity,
                total,
                AuditableMapper.fromEntity(m)
        );
    }
}
