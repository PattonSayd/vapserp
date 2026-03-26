package vasp.backend.enums;

public enum ProjectStatus {
    DRAFT(1),
    SUBMITTED(2),
    UNDER_REVIEW(3),
    APPROVED(4),
    IN_PROGRESS(5),
    ON_HOLD(6),
    COMPLETED(7),
    CANCELLED(8),
    REJECTED(9),
    ARCHIVED(10);

    private final int numVal;

    ProjectStatus(int numVal) {
        this.numVal = numVal;
    }

    public int getNumVal() {
        return numVal;
    }
}
