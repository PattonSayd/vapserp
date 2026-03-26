package vasp.backend.dto.purchasing.request;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseRequestResponseDto(
    UUID id,
    NamedRef movementGroup1,
    NamedRef movementGroup2,
    NamedRef movementGroup3,
    LocalDate date,
    String documentSerial,
    Long documentNumber,
    String externalDocumentNo,
    LocalDate externalDocumentDate,
    List<PurchaseRequestDetailsResponseDto> lines
) {
    public static PurchaseRequestResponseDto fromEntity(PurchaseRequest entity,List<PurchaseRequestDetailsResponseDto> lines) {
        return new PurchaseRequestResponseDto(
            entity.getId(),
            entity.getMovementGroup1() != null ?  new NamedRef(entity.getMovementGroup1().getId(),entity.getMovementGroup1().getName()) : null,
            entity.getMovementGroup2() != null ?  new NamedRef(entity.getMovementGroup2().getId(),entity.getMovementGroup2().getName()) : null,
            entity.getMovementGroup3() != null ?  new NamedRef(entity.getMovementGroup3().getId(),entity.getMovementGroup3().getName()) : null,
            entity.getDate(),
            entity.getDocumentSerial(),
            entity.getDocumentNumber(),
            entity.getExternalDocumentNo(),
            entity.getExternalDocumentDate(),
            lines
        );
    }
}
