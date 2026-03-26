package vasp.backend.dto.movement.saleReturnWaybill;


import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotNull;
import lombok.Builder;
import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.dto.movement.common.BaseMovementFields;
import vasp.backend.dto.movement.common.BaseMovementMapper;
import vasp.backend.entities.movement.StockMovement;
import vasp.backend.enums.movement.StockTransactionType;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Builder
public record SaleReturnWaybillCreateDto(
        UUID movementGroup1,
        UUID movementGroup2,
        UUID movementGroup3,
        StockTransactionType stockTransactionType,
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
        @JsonFormat(pattern = "yyyy-MM-dd")
        LocalDate deliveryDate,
        @NotNull
        UUID accountId,
        @NotNull
        UUID currencyId,
        UUID branchId,
        @NotZeroPositiveNumber
        BigDecimal exchangeRate,
        List<SaleReturnWaybillDetailsCreateDto> details
) implements BaseMovementFields {
    public static StockMovement toEntity(SaleReturnWaybillCreateDto dto,
                                         BaseMovementMapper mapper, Long documentNumber) {
        return mapper.mapSharedFields(dto, documentNumber);
    }
}