package vasp.backend.dto.stock.color;

import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.List;
import java.util.UUID;

public record ColorGroupDetailCreateDto(@NotEmptyOrNull UUID groupId, List<UUID> colorIds) {
}
