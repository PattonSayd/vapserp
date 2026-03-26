package vasp.backend.enums;

public enum UsageType {

    BOTH(0),
    MOBILE(1),
    WEB(2);

    private int numVal;
    UsageType(int numVal) {
        this.numVal = numVal;
    }

    public int getNumVal() {
        return numVal;
    }

    // Static method to get enum by number
    public static UsageType fromNumVal(int numVal) {
        for (UsageType type : UsageType.values()) {
            if (type.numVal == numVal) {
                return type;
            }
        }
        throw new IllegalArgumentException("No enum constant with numVal " + numVal);
    }

}
