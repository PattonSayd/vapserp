package vasp.backend.enums.purchasing;


import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum ItemtypeEnum {
     STOCK,
    SERVICE,
    EXPENSE,
    FIXED_ASSET
}
