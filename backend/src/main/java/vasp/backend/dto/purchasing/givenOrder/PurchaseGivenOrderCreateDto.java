package vasp.backend.dto.purchasing.givenOrder;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Builder;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.purchasing.request.PurchaseRequestCreateDetailDto;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.movement.MovementGroup;
import vasp.backend.entities.purchasing.givenOrder.PurchaseGivenOrder;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record PurchaseGivenOrderCreateDto(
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
    @NotNull
    UUID supplierId,
    UUID addressId,
    @Valid
    @NotNull
    List<PurchaseGivenOrderCreateDetailDto> details
) {
    public static PurchaseGivenOrder fromDto(PurchaseGivenOrderCreateDto dto, Customer supplier) {
        PurchaseGivenOrder entity = new PurchaseGivenOrder();
        entity.setDate(dto.date());
        entity.setDocumentSerial(dto.documentSerial());
        entity.setExternalDocumentNo(dto.externalDocumentNo());
        entity.setExternalDocumentDate(dto.externalDocumentDate());
        entity.setSupplier(supplier);
        return entity;
    }
}
