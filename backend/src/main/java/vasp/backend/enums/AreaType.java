package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum AreaType {
    REGION,
    COUNTRY,
    CITY,
    DISTRICT,
    NEIGHBORHOOD
}
