package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum BarcodeTypes {
    EAN13,
    EAN8,
    ASCII,
    CODE128,
    ITF14,
    UPCA,
    UPCE;
}
