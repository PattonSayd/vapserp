"use client";
import Input from "@/components/ui/input";
import Button from "@/components/ui/button";
import { UserRoundPlus } from "lucide-react";
import CreateRoleDetails from "./create-role-details";
import { ToastContainer, toast } from "react-toastify";
import { getAllModules } from "@/services/admin-panel/modules-card";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import React, { useState, useCallback, useMemo, useEffect } from "react";
import { createNewRole, getAllRoles, PAGE_SIZE } from "@/services/admin-panel/role-card";
import { RoleFormState, RoleList, RolesButtonConfig, ModuleField, ModulesPermissionsState, PermissionType, BackendModule, CreateRoleResponse, CreateRolePayload } from "@/types/api/admin-panel/roles";

const processModules = (backendModules: BackendModule[]): { uiState: ModulesPermissionsState; payloadList: BackendModule[] } => {
  const uiState: ModulesPermissionsState = {};
  const payloadList: BackendModule[] = [];
  const seenIds = new Set<string>();

  const processModule = (module: BackendModule, level: number = 0, parentId?: string) => {
    uiState[module.id] = {
      id: module.id,
      name: module.name,
      type: module.type,
      level,
      parentId,
      isExpanded: false,
      isExpandable: !!module.submenus && module.submenus.length > 0,
      permissions: {
        view: module.viewRecordScope !== "NONE",
        add: module.createRecordScope !== "NONE",
        edit: module.updateRecordScope !== "NONE",
        delete: module.deleteRecordScope !== "NONE",
      },
      fieldNames: module.fieldNames || [],
    };

    if (module.type === "GROUP" && module.submenus && module.submenus.length > 0) {
      module.submenus.forEach((submenu: BackendModule) => {
        if (!seenIds.has(submenu.id)) { seenIds.add(submenu.id); payloadList.push(submenu)}
      });
    }

    if (module.submenus) {
      module.submenus.forEach((submenu: BackendModule) => processModule(submenu, level + 1, module.id));
    }
  };
  backendModules.forEach((module) => processModule(module));  
  return { uiState, payloadList };
};

const CreateRole = () => {
  const [roleName, setRoleName] = useState<RoleFormState>({ name: "" });
  const [modules, setModules] = useState<ModulesPermissionsState>({});
  const [modulesPayload, setModulesPayload] = useState<BackendModule[]>([]);
  const { refetch } = useInfiniteFetch<RoleList>({ fetcher: getAllRoles, pageSize: PAGE_SIZE });
  
  useEffect(() => {
    const fetchModules = async () => {
        const response = await getAllModules();        
        const backendModules = response.modules;        
        const { uiState, payloadList } = processModules(backendModules);
        setModules(uiState);
        setModulesPayload(payloadList);
    };
    fetchModules();
  }, []);

  const handleChange = useCallback(
    (field: keyof RoleFormState, value: string) => {setRoleName((prev) => ({ ...prev, [field]: value }))}, []
  );

  const handleReset = useCallback(() => { setRoleName({ name: "" }); toast.info("Xanalar bosildi")}, []);

  const transformedModules = useMemo(() => {
    return modulesPayload.map((moduleFromPayload) => {
      const moduleInState = modules[moduleFromPayload.id];
      
      return {
        moduleId: moduleFromPayload.id,
        viewRecordScope: moduleInState?.permissions.view ? "ALL" : "NONE",
        viewTimeScope: "ANY",
        createRecordScope: moduleInState?.permissions.add ? "ALL" : "NONE",
        createTimeScope: "ANY",
        updateRecordScope: moduleInState?.permissions.edit ? "ALL" : "NONE",
        updateTimeScope: "ANY",
        deleteRecordScope: moduleInState?.permissions.delete ? "ALL" : "NONE",
        deleteTimeScope: "ANY",
        fieldPermissions: null,
      };
    });
  }, [modulesPayload, modules]);

  const handleSubmit = useCallback(async () => {
    if (roleName.name.trim() === "") { toast.warning("Name xanasi bosdur"); return}
    const payload = { name: roleName.name, modules: transformedModules };
      const result = (await createNewRole(payload as CreateRolePayload)) as CreateRoleResponse;
      if (result.success) {
        refetch();
        setRoleName({ name: "" });
    }
  }, [roleName.name, transformedModules, refetch]);

  const handleToggleExpand = useCallback((id: string) => {
    setModules((prev) => {
      const mod = prev[id];
      if (!mod) return prev;
      return { ...prev, [id]: { ...mod, isExpanded: !mod.isExpanded } };
    });
  }, []);

  const handlePermissionChange = useCallback(
    (id: string, permission: PermissionType, value: boolean | string) => {
      setModules((prev) => {
        const mod = prev[id];
        if (!mod) return prev;
        return { ...prev, [id]: { ...mod, permissions: { ...mod.permissions, [permission]: value }}};
      });
    }, []
  );

  const visibleModules = useMemo<ModuleField[]>(() => {
    const moduleArray = Object.values(modules);
    const result: ModuleField[] = [];
    const addModuleWithChildren = (mod: ModuleField) => {
      result.push(mod);
      if (mod.isExpanded && mod.isExpandable) {
        const children = moduleArray.filter((m) => m.parentId === mod.id);
        children.forEach(addModuleWithChildren);
      }
    };
    
    moduleArray.filter((m) => m.level === 0).forEach(addModuleWithChildren);
    return result;
  }, [modules]);

  const buttons: RolesButtonConfig[] = useMemo(
    () => [
      {
        label: "Reset to Default",
        onClick: handleReset,
        classes:
          "!px-4 !py-2 !text-xs !font-normal !text-gray-700 !bg-transparent !border !border-[#d1d5db] !rounded-md hover:!bg-gray-50 !transition-colors",
      },
      {
        label: "Save",
        onClick: handleSubmit,
        classes:
          "!px-4 py-2 !text-sm !font-medium text-white bg-base-400 !rounded-md hover:bg-base-500 !transition-colors",
      },
    ], [handleReset, handleSubmit]
  );

  return (
    <div className="flex flex-col gap-4">
      <section className="flex items-center justify-end gap-3">
        {buttons.map((btn) => (
          <Button
            key={btn.label}
            type="button"
            onClick={btn.onClick}
            classes={btn.classes} >
              {btn.label}
          </Button>
        ))}
      </section>
      <section className="grid grid-cols-1 md:grid-cols-2 gap-2 w-full">
        <Input
          key="name"
          size="xs"
          required
          type="text"
          name="name"
          labelId="Name"
          value={roleName.name}
          placeholder="Enter Role Name"
          onChange={(e) => handleChange("name", e.target.value)}
          startIcon={<UserRoundPlus className="w-5 h-5" />}
          classes="!border-base-400 !placeholder-blue-600 focus-within:!border-base-500 !min-w-[200px] max-w-[500px]" />
      </section>
      <CreateRoleDetails
        modules={modules}
        visibleModules={visibleModules}
        onToggleExpand={handleToggleExpand}
        onPermissionChange={handlePermissionChange} />
      <ToastContainer />
    </div>
  );
};

export default React.memo(CreateRole);