package vasp.backend.dto.common;

import java.math.BigDecimal;
import java.util.UUID;

public record ColorLineResponseDto (UUID id, NamedRef color, BigDecimal quantity) {
}
