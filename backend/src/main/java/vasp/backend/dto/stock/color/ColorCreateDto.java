package vasp.backend.dto.stock.color;

import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.stock.color.Color;

public record ColorCreateDto(@NotEmptyOrNull String name, String hexCode) {

    public static Color toEntity(ColorCreateDto colorCreateDto) {
        Color color = new Color();
        color.setName(colorCreateDto.name());
        color.setHexCode(colorCreateDto.hexCode());
        return color;
    }

}
