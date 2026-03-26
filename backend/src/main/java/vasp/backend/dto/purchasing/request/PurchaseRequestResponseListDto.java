package vasp.backend.dto.purchasing.request;

import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseRequestResponseListDto(
    UUID id,
    UUID movementGroup1,
    UUID movementGroup2,
    UUID movementGroup3,
    LocalDate date,
    String documentSerial,
    Long documentNumber,
    String externalDocumentNo,
    LocalDate externalDocumentDate
) {
    public static PurchaseRequestResponseListDto fromEntity(PurchaseRequest entity) {
        return new PurchaseRequestResponseListDto(
            entity.getId(),
            entity.getMovementGroup1() != null ? entity.getMovementGroup1().getId() : null,
            entity.getMovementGroup2() != null ? entity.getMovementGroup2().getId() : null,
            entity.getMovementGroup3() != null ? entity.getMovementGroup3().getId() : null,
            entity.getDate(),
            entity.getDocumentSerial(),
            entity.getDocumentNumber(),
            entity.getExternalDocumentNo(),
            entity.getExternalDocumentDate()
        );
    }
}
