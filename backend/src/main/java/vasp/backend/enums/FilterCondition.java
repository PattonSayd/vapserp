package vasp.backend.enums;

public enum FilterCondition {

    EQUALS("="),
    CONTAINS("in"),
    GREATE(">");

    private final String operator;

    FilterCondition(String operator) {
        this.operator = operator;
    }

    public String getOperator() {
        return operator;
    }
}
