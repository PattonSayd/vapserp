package vasp.backend.dto.customer.customerSubGroup;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;

import java.util.UUID;

public record CustomerSubGroupCreateDto(@NotNull UUID mainGroupId, @NotEmptyOrNull String name) {
}
