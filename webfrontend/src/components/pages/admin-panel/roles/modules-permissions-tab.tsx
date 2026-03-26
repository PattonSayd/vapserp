import { memo } from "react";
import Button from "@/components/ui/button";
import { ChevronRight, ChevronDown } from "lucide-react";
import Checkbox from "@/components/ui/check-box/check-box";
import { ModuleRowProps, PermissionType, ModulesPermissionsTabProps } from "@/types/api/admin-panel/roles";

const ModulesPermissionsTab = ({ visibleModules, onToggleExpand, onPermissionChange }: ModulesPermissionsTabProps) => {
  const ModulesPermissionsTabRowModule = ({ module, onToggleExpand, onPermissionChange }: ModuleRowProps) => {
    const indentMap: Record<number, string> = { 0: "pl-4", 1: "pl-8", 2: "pl-12", 3: "pl-16" };
    const indentClass = indentMap[module.level] || "pl-4";

    const renderPermissionControl = ( permission: PermissionType, value: boolean | string ) => (
      <Checkbox
        checked={typeof value === "boolean" ? value : value === "Yes"}
        onChange={(checked) => onPermissionChange(module.id, permission, checked)}
        IconSize="md"
        boxClassName="!w-5 !h-5 !mx-auto"
        classes="!flex !items-center !justify-center !gap-0 h-full"
        label="" />
    );

    const handleToggle = () => {if (module.isExpandable) {onToggleExpand(module.id)}};
    const showAddDelete = module.level !== 2;

    return (
      <tr className="border-b border-base-100 hover:bg-base-100">
        <td
          onClick={handleToggle}
          className={`py-3 text-sm ${indentClass} ${module.isExpandable && "cursor-pointer"}`} >
          <section className="flex items-center">
            {module.isExpandable && (
              <Button classes="!mr-2 !text-center !p-[2px]">
                {module.isExpanded ? (<ChevronDown className="w-4 h-4" />) : (<ChevronRight className="w-4 h-4" />)}
              </Button>
            )}
            <span className={module.level === 2 ? "text-base-400" : ""}>
              {module.name.replace(/_/g, " ")}
            </span>
          </section>
        </td>
        <td className="py-3 text-center">{renderPermissionControl("view", module.permissions.view)}</td>
        {showAddDelete ? (
          <td className="py-3 text-center">{renderPermissionControl("add", module.permissions.add)}</td>
        ) : (
          <td className="py-3"></td>
        )}
        <td className="py-3 text-center">{renderPermissionControl("edit", module.permissions.edit)}</td>
        {showAddDelete ? (
          <td className="py-3 text-center">{renderPermissionControl("delete", module.permissions.delete)}</td>
        ) : (
          <td className="py-3"></td>
        )}
      </tr>
    );
  };

  const MemoizedRow = memo(ModulesPermissionsTabRowModule);

  return (
    <section className="border border-base-200 rounded-lg overflow-hidden">
      <table className="w-full">
        <thead className="bg-muted/50 border-b border-base-200">
          <tr>
            <th className="text-left py-3 px-4 font-medium">Name</th>
            <th className="text-center py-3 px-6 font-medium w-20">View</th>
            <th className="text-center py-3 px-4 font-medium w-20">Add</th>
            <th className="text-center py-3 px-4 font-medium w-20">Edit</th>
            <th className="text-center py-3 px-4 font-medium w-20">Delete</th>
          </tr>
        </thead>
        <tbody>
          {visibleModules.map((module) => (
            <MemoizedRow
              key={module.id}
              module={module}
              onToggleExpand={onToggleExpand}
              onPermissionChange={onPermissionChange} />
          ))}
        </tbody>
      </table>
    </section>
  );
};

export default ModulesPermissionsTab;