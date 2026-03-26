package vasp.backend.dto.movement.common;


import vasp.backend.annotations.number.NotZeroPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.math.BigDecimal;
import java.util.UUID;

public record PartialColorCreateDto(@NotEmptyOrNull UUID id,@NotZeroPositiveNumber BigDecimal count) {

}
