package vasp.backend.enums;

import java.util.List;

/**
 * Enum representing various main modules in the system.
 */
public enum ModuleEnum implements IModule {
    //Main modules
    STOCK_MANAGEMENT("Stock Management", ModuleType.MODULE, null),
    SALES_MANAGEMENT("Sales Management", ModuleType.MODULE, null),
    PURCHASING_MANAGEMENT("Purchasing Management", ModuleType.MODULE, null),
    FINANCIAL_MANAGEMENT("Financial Management", ModuleType.MODULE, null),
    SERVICE_EXPENSE_MANAGEMENT("Service & Expense Management", ModuleType.MODULE, null),
    FOREIGN_TRADE("Foreign Trade", ModuleType.MODULE, null),
    PRODUCTION("Production", ModuleType.MODULE, null),
    GENERAL_ACCOUNTING("General Accounting", ModuleType.MODULE, null),
    HUMAN_RESOURCES("Human Resources", ModuleType.MODULE, null),
    RETAIL_SALES("Retail Sales", ModuleType.MODULE, null),
    SERVICE("Service", ModuleType.MODULE, null),
    CONSTRUCTION("Construction", ModuleType.MODULE, null),
    CRM("CRM", ModuleType.MODULE, null),
    WORKFLOW("Workflow", ModuleType.MODULE, null),
    SETTINGS("Settings", ModuleType.MODULE, null),
    ;


    private final String displayName;
    private final ModuleType moduleType;
    private final List<IModule> parent;

    ModuleEnum(String displayName, ModuleType moduleType, List<IModule> parent) {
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
