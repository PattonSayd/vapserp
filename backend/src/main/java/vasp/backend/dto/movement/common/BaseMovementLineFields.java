package vasp.backend.dto.movement.common;

import jakarta.validation.constraints.Min;
import vasp.backend.annotations.number.NotNullInteger;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public interface BaseMovementLineFields {

    @NotNullInteger
    @Min(1)
    Integer lineNumber();

    @NotEmptyOrNull
    UUID productId();

    BigDecimal quantity();

    UUID stockUnitId();

    BigDecimal unitPrice();

    BigDecimal subTotal();

    BigDecimal netAmount();

    UUID batchId();

    UUID responsibilityCenterId();

    UUID projectId();

    String lineDescription();

    List<PartialColorCreateDto> colors();

    List<PartialSizeCreateDto> sizes();
}