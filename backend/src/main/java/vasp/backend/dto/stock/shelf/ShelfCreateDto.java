package vasp.backend.dto.stock.shelf;

import vasp.backend.annotations.text.NotEmptyOrNull;

public record ShelfCreateDto(@NotEmptyOrNull String name, String description) {
}
