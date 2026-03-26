package vasp.backend.dto.purchasing.interWarehouseOrder;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.purchasing.InterWarehouseOrder;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record InterWarehouseOrderCreateDto(

        @NotNull
        LocalDate date,

        LocalDate deliveryDate,

        @NotEmptyOrNull
        String documentSerial,

        String externalDocNo,

        LocalDate externalDocDate,

        @NotEmptyOrNull
        UUID fromWarehouseId,

        @NotEmptyOrNull
        UUID toWarehouseId,

        List<InterWarehouseOrderLineCreateDto> lines
) {

    public static InterWarehouseOrder toEntity(InterWarehouseOrderCreateDto header) {

        InterWarehouseOrder entity = new InterWarehouseOrder();
        entity.setDate(header.date());
        entity.setDeliveryDate(header.deliveryDate());
        entity.setDocumentSerial(header.documentSerial());
        entity.setExternalDocNo(header.externalDocNo());
        entity.setExternalDocDate(header.externalDocDate());
        return entity;
    }
}
