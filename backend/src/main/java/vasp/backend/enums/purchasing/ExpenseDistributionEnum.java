package vasp.backend.enums.purchasing;


import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum ExpenseDistributionEnum {
     MARKETVALUE,
    VOLUME,
    WEIGHT
}
