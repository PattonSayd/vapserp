package vasp.backend.dto.stock.size;

import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.List;
import java.util.UUID;


public record SizeGroupDetailCreateDto(@NotEmptyOrNull UUID groupId, List<UUID> sizeIds) {
}