package vasp.backend.dto.movement.warehouseExit;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import org.hibernate.validator.constraints.Length;
import vasp.backend.dto.movement.common.BaseMovementFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.entities.movement.StockMovement;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;


@Builder
public record WarehouseExitCreateDto(@NotNull
                                     @JsonFormat(pattern = "yyyy-MM-dd")
                                     LocalDate documentDate,
                                     @NotNull
                                     @Length(max = 4)
                                     String documentSerial,
                                     String externalDocumentNumber,
                                     @JsonFormat(pattern = "yyyy-MM-dd")
                                     LocalDate externalDocumentDate,
                                     @JsonFormat(pattern = "yyyy-MM-dd")
                                     LocalDate deliveryDate,
                                     UUID movementGroup1,
                                     UUID movementGroup2,
                                     UUID movementGroup3,
                                     @Valid
                                     List<WarehouseExitDetailsCreateDto> details
) implements BaseMovementFields {
    public static StockMovement toEntity(WarehouseExitCreateDto dto,
                                         BaseMovementMapper mapper, Long documentNumber) {
        return mapper.mapSharedFields(dto, documentNumber);
    }
}