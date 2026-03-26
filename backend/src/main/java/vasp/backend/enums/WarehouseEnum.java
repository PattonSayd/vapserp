package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum WarehouseEnum {
    CONTINUE,
    WARN_AND_CONTINUE,
    WARN_AND_STOP
}