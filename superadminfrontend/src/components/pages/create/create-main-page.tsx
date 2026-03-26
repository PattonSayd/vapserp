"use client";
import React from "react";
import ActiveTabs from "./active-tabs";
import CreateAdmin from "./create-admin";
import CreateGeneral from "./create-general";
import { useCallback, useState } from "react";
import CreateSettings from "./create-settings";
import { TABS } from "@/consts/create-organization/create-main-page";
import { CreateMainPageProps } from "@/types/component/create-main-page-type";

const CreateMainPage = ({ generalRef, adminRef, settingsRef }: CreateMainPageProps) => {
  const [activeTab, setActiveTab] = useState<number>(0);
  const handleTabChange = useCallback((tabId: number) => {
    setActiveTab(tabId);
  }, []);

  return (
    <div className="flex flex-col gap-5 mx-auto h-[440px] py-5">
      <ActiveTabs
        tabs={TABS}
        activeTab={activeTab}
        onTabChange={handleTabChange}
      />
      <div style={{ display: activeTab === 0 ? "block" : "none" }}>
        <CreateGeneral ref={generalRef} />
      </div>
      <div style={{ display: activeTab === 1 ? "block" : "none" }}>
        <CreateAdmin ref={adminRef} />
      </div>
      <div style={{ display: activeTab === 2 ? "block" : "none" }}>
        <CreateSettings ref={settingsRef} />
      </div>
    </div>
  );
};

export default React.memo(CreateMainPage);
