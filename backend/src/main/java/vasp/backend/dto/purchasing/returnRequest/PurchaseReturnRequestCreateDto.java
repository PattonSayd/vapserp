package vasp.backend.dto.purchasing.returnRequest;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.PurchaseReturnRequest;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record PurchaseReturnRequestCreateDto(

        @NotNull
        LocalDate date,

        LocalDate deliveryDate,

        @NotEmptyOrNull
        String documentSerial,

        String externalDocNo,

        LocalDate externalDocDate,

        @NotEmptyOrNull
        UUID supplierId,

        @NotEmptyOrNull
        UUID warehouseId,

        @NotEmptyOrNull
        List<PurchaseReturnRequestLineCreateDto> lines
) {
    public static PurchaseReturnRequest toEntity(PurchaseReturnRequestCreateDto dto) {
        PurchaseReturnRequest entity = new PurchaseReturnRequest();
        entity.setDate(dto.date());
        entity.setDeliveryDate(dto.deliveryDate());
        entity.setDocumentSerial(dto.documentSerial());
        entity.setExternalDocNo(dto.externalDocNo());
        entity.setExternalDocDate(dto.externalDocDate());
        return entity;
    }
}