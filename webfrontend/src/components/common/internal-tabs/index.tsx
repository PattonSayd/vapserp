import React from "react";
import Button from "@/components/ui/button";
import { IInternalTabsProps,IInternalTab } from "@/types/common/tabs";

const InternalTabs = ({ activeTab, setActiveTab, tabs,}: IInternalTabsProps) => {
  return (
    <>
      <div className="flex bg-base-100 my-6 rounded-sm shadow">
        {tabs.map(({ key, name, disabled = false, title }: IInternalTab) => (
            <div key={key} className="relative group">
              <Button
                disabled={disabled}
                onClick={() => setActiveTab(key)} 
                classes={`${ activeTab !== key ? "!bg-transparent text-base-100" : "" } py-2 px-4 text-xs`}
              >
                {name}
              </Button>
              {disabled && title && (
                <div className="absolute bottom-full left-1/2 transform -translate-x-1/2 mb-2 px-3 py-1.5 bg-gray-800 text-white text-xs rounded opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all duration-200 whitespace-nowrap pointer-events-none z-10">
                  {title}
                  <div className="absolute top-full left-1/2 transform -translate-x-1/2 -mt-1 border-4 border-transparent border-t-gray-800"></div>
                </div>
              )}
            </div>
        ))}
      </div>

      {tabs[activeTab].component}
    </>
  );
};

export default InternalTabs;
