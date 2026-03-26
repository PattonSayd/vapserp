package vasp.backend.enums.customer;

import lombok.Getter;

@Getter
public enum BusinessType {
    //0 Goods and services are bought and sold,
    //1 Goods and services are only sold,
    //2 Goods and services are only purchased,
    //3 Only monetary transactions are carried out,
    BUY_SELL(0),
    SELL_ONLY(1),
    BUY_ONLY(2),
    MONETARY(3),
    NONE(4);

    private final int numVal;

    BusinessType(int numVal) {
        this.numVal = numVal;
    }

    // Static method to get enum by number
    public static BusinessType fromNumVal(int numVal) {
        for (BusinessType type : BusinessType.values()) {
            if (type.numVal == numVal) {
                return type;
            }
        }
        throw new IllegalArgumentException("No enum constant with numVal " + numVal);
    }
}
