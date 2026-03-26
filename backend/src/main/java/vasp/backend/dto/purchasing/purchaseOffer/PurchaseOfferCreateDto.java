package vasp.backend.dto.purchasing.purchaseOffer;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Builder;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.purchaseOffer.PurchaseOffer;

import java.time.LocalDate;
import java.util.List;

@Builder
public record PurchaseOfferCreateDto(
    @Size(max = 4)
    String documentSerial,
    @NotNull
    @JsonFormat(pattern = "yyyy-MM-dd")
     LocalDate date,
    @NotEmptyOrNull
    String externalDocumentNo,
    LocalDate externalDocumentDate,
    String accountCode,

    @Valid
    @NotNull
    List<PurchaseOfferCreateDetailDto> details
) {
    public static PurchaseOffer fromDto(PurchaseOfferCreateDto dto) {
        PurchaseOffer entity = new PurchaseOffer();
        entity.setDate(dto.date());
        entity.setAccountCode(dto.accountCode());
        entity.setDocumentSerial(dto.documentSerial());
        entity.setExternalDocumentNo(dto.externalDocumentNo());
        entity.setExternalDocumentDate(dto.externalDocumentDate());

        return entity;
    }
}
