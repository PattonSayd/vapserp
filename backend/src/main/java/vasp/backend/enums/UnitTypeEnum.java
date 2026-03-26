package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum UnitTypeEnum {
    QUANTITY,
    WEIGHT,
    VOLUME,
    AREA,
    LENGTH,
    TIME,
    ENERGY
}
