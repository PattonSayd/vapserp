package vasp.backend.enums;

import java.util.List;

/**
 * Interface representing a module in the system.
 */
public interface IModule {
    String getDisplayName();

    ModuleType getModuleType();

    List<IModule> getParent();
}
