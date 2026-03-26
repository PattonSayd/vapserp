package vasp.backend.enums;

/**
 * Enum representing different types of modules in the system.
 */
public enum ModuleType {
    MODULE("Module"),
    GROUP("Group"),
    DEFINITION_CARD("Definition Card"),
    DOCUMENT("Document"),
    LEDGER("Ledger"),
    OPERATION("Operation"),
    REPORT("Report"),
    SETTINGS("Settings");

    private final String displayName;

    ModuleType(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
