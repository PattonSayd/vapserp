package vasp.backend.enums.movement;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum StockMovementType {
    INBOUND,
    OUTBOUND,
    TRANSFER
}