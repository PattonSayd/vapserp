import { useCallback, memo } from "react";
import Button from "@/components/ui/button";
import { ChevronRight, ChevronDown } from "lucide-react";
import Checkbox from "@/components/ui/check-box/check-box";
import { ModuleRowProps, PermissionType } from "@/types/api/admin-panel/roles";

const ModulesPermissionsTabRowModule = ({  module,  onToggleExpand,  onPermissionChange }: ModuleRowProps) => {
  const indentMap: Record<number, string> = { 0: "pl-4", 1: "pl-8", 2: "pl-12", 3: "pl-16"};
  const indentClass = indentMap[module.level] || "pl-4";
  
  const renderPermissionControl = useCallback(
    (permission: PermissionType, value: boolean | string) => (
      <Checkbox
      IconSize="md"
        checked={typeof value === "boolean" ? value : value === "Yes"}
        onChange={(checked) => onPermissionChange(module.id, permission, checked)}
        boxClassName="!w-5 !h-5 !mx-auto"
        classes="!flex !items-center !justify-center !gap-0 h-full"
        label="" />
    ), [module.id, onPermissionChange]
  );

  const handleToggle = useCallback(() => {
      if (module.isExpandable) {onToggleExpand(module.id)}
    }, [module.id, module.isExpandable, onToggleExpand]
  );

  const showAddDelete = module.level !== 2;

  return (
    <tr className="border-b border-base-200 hover:bg-base-100">
      <td 
        onClick={handleToggle} className={`py-3 text-sm ${indentClass} ${module.isExpandable && "cursor-pointer"}`}> 
        <section className="flex items-center">
          {module.isExpandable && (
            <Button classes="!mr-2 !text-center !p-[2px]">
              {module.isExpanded ? (<ChevronDown className="w-4 h-4" />) : (<ChevronRight className="w-4 h-4" /> )}
            </Button>
          )}
          <span className={module.level === 2 ? "text-base-400" : ""}>
            {module.name}
          </span>
        </section>
      </td>

      <td className="py-3 text-center">{renderPermissionControl("view", module.permissions.view)}</td>
      {showAddDelete && (<td className="py-3 text-center">{renderPermissionControl("add", module.permissions.add)}</td>)}
      <td className="py-3 text-center">{renderPermissionControl("edit", module.permissions.edit)}</td>
      {showAddDelete && (<td className="py-3 text-center">{renderPermissionControl("delete", module.permissions.delete)}</td>)}
    </tr>
  );
};

export default memo(
  ModulesPermissionsTabRowModule,
  (prevProps, nextProps) =>
    prevProps.module === nextProps.module &&
    prevProps.onToggleExpand === nextProps.onToggleExpand &&
    prevProps.onPermissionChange === nextProps.onPermissionChange
);
