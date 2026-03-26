package vasp.backend.dto.customer.customerMainGroup;

import vasp.backend.annotations.text.NotEmptyOrNull;

public record CustomerMainGroupCreateDto(@NotEmptyOrNull String name) {
}
