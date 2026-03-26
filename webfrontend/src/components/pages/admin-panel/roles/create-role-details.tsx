"use client";
import { useCallback, useState } from "react";
import TableFiltersTab from "./table-filters-tab";
import SpecialUseDatesTab from "./special-use-dates-tab";
import OtherPermissionsTab from "./other-permissions-tab";
import ModulesPermissionsTab from "./modules-permissions-tab";
import CreateRoleDetailsTabNav from "./create-role-details-tab-nav";
import { CreateRoleDetailsProps } from "@/types/api/admin-panel/roles";

const TABS = [
  { id: 0, label: "Modules Permissions" },
  { id: 1, label: "Special Use Dates" },
  { id: 2, label: "Table Filters" },
  { id: 3, label: "Other Permissions" },
];

const CreateRoleDetails = ({
  modules,
  visibleModules,
  onToggleExpand,
  onPermissionChange,
}: CreateRoleDetailsProps) => {
  const [activeTab, setActiveTab] = useState<number>(0);
  const handleTabChange = useCallback((tabId: number) => {setActiveTab(tabId)}, []);

  return (
    <div className="flex flex-col gap-4 bg-white overflow-hidden">
      <CreateRoleDetailsTabNav
        tabs={TABS}
        activeTab={activeTab}
        onTabChange={handleTabChange} />

      {activeTab === 0 && (
        <ModulesPermissionsTab
          modules={modules}
          visibleModules={visibleModules}
          onToggleExpand={onToggleExpand}
          onPermissionChange={onPermissionChange} />
      )}
      {activeTab === 1 && <SpecialUseDatesTab />}
      {activeTab === 2 && <TableFiltersTab />}
      {activeTab === 3 && <OtherPermissionsTab />}
    </div>
  );
};

export default CreateRoleDetails;
