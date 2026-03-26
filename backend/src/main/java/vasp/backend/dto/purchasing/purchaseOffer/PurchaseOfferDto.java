package vasp.backend.dto.purchasing.purchaseOffer;

import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;

import java.time.LocalDate;
import java.util.UUID;

public record PurchaseOfferDto(
    UUID id,
    LocalDate date,
    String documentSerial,
    Long documentNumber,
    String externalDocumentNo,
    LocalDate externalDocumentDate
) {
    public static PurchaseOfferDto fromEntity(PurchaseOffer entity) {
        return new PurchaseOfferDto(
            entity.getId(),
            entity.getDate(),
            entity.getDocumentSerial(),
            entity.getDocumentNumber(),
            entity.getExternalDocumentNo(),
            entity.getExternalDocumentDate()
        );
    }
}
