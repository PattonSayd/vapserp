package vasp.backend.enums.customer;


import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Getter;

@Getter
@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum PartyType {
    DEBTOR(0),
    CREDITOR(1),
    BOTH(2),
    NONE(3);

    private final int numVal;

    PartyType(int numVal) {
        this.numVal = numVal;
    }

    // Static method to get enum by number
    public static PartyType fromNumVal(int numVal) {
        for (PartyType type : PartyType.values()) {
            if (type.numVal == numVal) {
                return type;
            }
        }
        throw new IllegalArgumentException("No enum constant with numVal " + numVal);
    }
}
