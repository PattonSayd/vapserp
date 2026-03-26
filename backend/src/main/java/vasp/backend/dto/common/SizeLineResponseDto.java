package vasp.backend.dto.common;

import java.math.BigDecimal;
import java.util.UUID;

public record SizeLineResponseDto(UUID id, NamedRef size, BigDecimal quantity) {
}
