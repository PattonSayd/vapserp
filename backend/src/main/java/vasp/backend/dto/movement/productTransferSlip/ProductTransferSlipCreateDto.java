package vasp.backend.dto.movement.productTransferSlip;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotNull;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.dto.movement.common.BaseMovementFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.entities.movement.StockMovement;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public record ProductTransferSlipCreateDto(
        UUID movementGroup1,
        UUID movementGroup2,
        UUID movementGroup3,
        @NotNull
        @Length(max = 4)
        String documentSerial,
        @Length(max = 50)
        String externalDocumentNumber,
        @NotNull
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate documentDate,
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate externalDocumentDate,
        @NotEmptyOrNull
        UUID warehouseId,
        List<ProductTransferSlipDetailsCreateDto> details
) implements BaseMovementFields {
    public static StockMovement toEntity(ProductTransferSlipCreateDto dto,
                                         BaseMovementMapper mapper, Long documentNumber) {
        return mapper.mapSharedFields(dto, documentNumber);
    }
}
