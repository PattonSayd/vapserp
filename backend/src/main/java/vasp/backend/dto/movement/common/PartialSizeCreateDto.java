package vasp.backend.dto.movement.common;


import vasp.backend.annotations.number.OnlyPositiveNumber;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.math.BigDecimal;
import java.util.UUID;

public record PartialSizeCreateDto(@NotEmptyOrNull  UUID id,@OnlyPositiveNumber BigDecimal count) {}
