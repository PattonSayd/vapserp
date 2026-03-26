import React from 'react';
import Button from "@/components/ui/button";
import { useCallback, useMemo } from "react";
import { TabNavigationProps } from '@/types/component/active-tabs-type';

const activeClasses = "!text-white bg-base-500 !w-sx font-medium !w-[300px]";
const baseClasses = "!px-6 !py-1 !text-sm !font-medium !transition-colors !rounded-sm !overflow-hidden";
const inactiveClasses = "!border-transparent !font-normal !w-[250px] !rounded-lg !overflow-hidden !bg-white !text-black hover:!bg-[#93B8EC]";

const ActiveTabs = ({ tabs, activeTab, onTabChange }: TabNavigationProps) => {
  const handleTabClick = useCallback(
    (id: number) => () => { onTabChange(id)}, [onTabChange]
  );

  const renderedTabs = useMemo(
    () =>
      tabs.map((tab) => {
        const isActive = activeTab === tab.id;
        return (
          <div key={tab.id} className="flex">
            <Button
              onClick={handleTabClick(tab.id)}
              classes={`${baseClasses} ${
                isActive ? activeClasses : inactiveClasses
              }`}
              startIcon={tab.icon}
            >
              {tab.label}
            </Button>
          </div>
        );
      }),
    [tabs, activeTab, handleTabClick]
  );
  
  return (
    <section className="bg-base-50 rounded-lg overflow-hidden">
      <nav className="flex">{renderedTabs}</nav>
    </section>
  );
};

export default React.memo(ActiveTabs);