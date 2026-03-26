package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Getter;

@Getter
@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum PriceCalculationType {

    MANUAL(0),
    FORMULA(1);

    private final int numVal;

    PriceCalculationType(int numVal) {
        this.numVal = numVal;
    }

}
