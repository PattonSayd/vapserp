package vasp.backend.dto.purchasing.request;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Builder;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseRequestCreateDto(
    UUID movementGroup1,
    UUID movementGroup2,
    UUID movementGroup3,
    @NotNull
    @JsonFormat(pattern = "yyyy-MM-dd")
     LocalDate date,
    @NotEmptyOrNull
    @Size(max = 4)
    String documentSerial,
    String externalDocumentNo,
    LocalDate externalDocumentDate,
    @Valid
    @NotNull
    List<PurchaseRequestCreateDetailDto> details
) {
    public static PurchaseRequest fromDto(PurchaseRequestCreateDto dto, MovementGroup movementGroup1, MovementGroup movementGroup2, MovementGroup movementGroup3) {
        PurchaseRequest entity = new PurchaseRequest();
        entity.setMovementGroup1(movementGroup1);
        entity.setMovementGroup2(movementGroup2);
        entity.setMovementGroup3(movementGroup3);
        entity.setDate(dto.date());
        entity.setDocumentSerial(dto.documentSerial());
        entity.setExternalDocumentNo(dto.externalDocumentNo());
        entity.setExternalDocumentDate(dto.externalDocumentDate());

        return entity;
    }
}
