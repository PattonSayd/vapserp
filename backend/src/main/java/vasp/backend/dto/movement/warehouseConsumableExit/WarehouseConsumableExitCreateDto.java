package vasp.backend.dto.movement.warehouseConsumableExit;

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

//Create dto
@Builder
public record WarehouseConsumableExitCreateDto(@NotNull
                                               @JsonFormat(pattern = "yyyy-MM-dd")
                                               LocalDate documentDate,
                                               @NotNull
                                               @Length(max = 4)
                                               String documentSerial,
                                               @Length(max = 50)
                                               String externalDocumentNumber,
                                               @JsonFormat(pattern = "yyyy-MM-dd")
                                               LocalDate externalDocumentDate,
                                               LocalDate deliveryDate,
                                               UUID movementGroup1,
                                               UUID movementGroup2,
                                               UUID movementGroup3,
                                               @Valid
                                               List<WarehouseConsumableExitDetailsCreateDto> details
) implements BaseMovementFields {

    //WarehouseCountEntryCreteDto -> StockMovement
    public static StockMovement toEntity(WarehouseConsumableExitCreateDto dto,
                                         BaseMovementMapper mapper, Long documentNumber) {
        return mapper.mapSharedFields(dto, documentNumber);
    }
}
