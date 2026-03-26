import Button from "@/components/ui/button";
import React, { useMemo, useCallback } from "react";
import { TabNavigationProps } from "@/types/api/admin-panel/roles";

const activeClasses ="!text-white !bg-base-900 !w-sx font-medium !w-[250px]";
const baseClasses ="!px-6 !py-1 !text-sm !font-medium !transition-colors !rounded-sm !overflow-hidden";
const inactiveClasses ="!border-transparent !font-normal !w-sx !rounded-lg !overflow-hidden !bg-white !text-black";

const CreateRoleDetailsTabNav = ({ tabs, activeTab, onTabChange }: TabNavigationProps) => {
  const handleTabClick = useCallback((id: number) => () => {onTabChange(id)},[onTabChange]);
  const renderedTabs = useMemo(
    () =>
      tabs.map((tab) => {
        const isActive = activeTab === tab.id;
        return (
          <Button
            key={tab.id}
            onClick={handleTabClick(tab.id)}
            classes={`${baseClasses} ${isActive ? activeClasses : inactiveClasses}`} >
              {tab.label}
          </Button>
        );
      }), [tabs, activeTab, handleTabClick]
  );
  return (
    <section className="py-1 bg-base-50 rounded-lg overflow-hidden">
      <nav className="flex">{renderedTabs}</nav>
    </section>
  );
};

export default React.memo(CreateRoleDetailsTabNav);
