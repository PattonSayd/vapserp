package vasp.backend.enums;

import java.util.List;

/**
 * Enum representing different module groups in the system.
 */
public enum ModuleGroupEnum implements IModule {
    //Module Groups
    DEFINITION_CARDS("Definition Cards", ModuleType.GROUP, null),
    DOCUMENTS("Documents", ModuleType.GROUP, null),
    LEDGERS("Ledgers", ModuleType.GROUP, null),
    OPERATIONS("Operations", ModuleType.GROUP, null),
    REPORTS("Reports", ModuleType.GROUP, null),
    SETTINGS("Settings", ModuleType.GROUP, null);

    private final String displayName;
    private final ModuleType moduleType;
    private final List<IModule> parent;

    ModuleGroupEnum(String displayName, ModuleType moduleType, List<IModule> parent) {
        this.displayName = displayName;
        this.moduleType = moduleType;
        this.parent = parent;
    }

    @Override
    public String getDisplayName() {
        return displayName;
    }

    @Override
    public ModuleType getModuleType() {
        return moduleType;
    }

    @Override
    public List<IModule> getParent() {
        return parent;
    }
}
