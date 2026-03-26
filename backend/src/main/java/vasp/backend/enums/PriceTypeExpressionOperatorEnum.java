package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Getter;

@Getter
@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum PriceTypeExpressionOperatorEnum {
    ADDITION(0),
    SUBTRACTION(1),
    MULTIPLICATION(2),
    DIVISION(3);


    private final int numVal;

    PriceTypeExpressionOperatorEnum(int numVal) {
        this.numVal = numVal;
    }

}
