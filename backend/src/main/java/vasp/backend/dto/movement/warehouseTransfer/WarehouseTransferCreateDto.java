package vasp.backend.dto.movement.warehouseTransfer;


import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.BaseMovementFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.entities.movement.StockMovement;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record WarehouseTransferCreateDto(
        UUID movementGroup1,
        UUID movementGroup2,
        UUID movementGroup3,
        @NotNull
        @Length(max = 4)
        String documentSerial,
        @Length(max = 50)
        String externalDocumentNumber,
        LocalDate documentDate,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate externalDocumentDate,
        @NotEmptyOrNull
        UUID toWarehouseId,
        @NotEmptyOrNull
        UUID fromWarehouseId,
        List<WarehouseTransferDetailsCreateDto> details
) implements BaseMovementFields {
    public static StockMovement toEntity(WarehouseTransferCreateDto dto,
                                         BaseMovementMapper mapper, Long documentNumber) {
        return mapper.mapSharedFields(dto, documentNumber);
    }
}
