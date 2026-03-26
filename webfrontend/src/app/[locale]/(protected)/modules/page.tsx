"use client";
import React from "react";
import { ToastContainer } from "react-toastify";
import { useModuleTabs } from "@/store/module-tabs";
import TabContent from "@/components/common/tabs/tab-content";
import TabContainer from "@/components/common/tabs/tab-container";

const MainPage = () => {
  const { tabs, activeTab } = useModuleTabs((state) => state);
  return (
    <div>
      <TabContainer />
      {tabs.length > 0 && (
        <div className="!m-2 paper">
          {activeTab ? (
            <TabContent tabKey={activeTab.name || ""} />
          ) : (
            <div>Aktiv tab seçilməyib.</div>
          )}
        </div>
      )}
      <ToastContainer
        draggable
        closeOnClick
        pauseOnHover
        autoClose={3000}
        position="top-right"
      />
    </div>
  );
};

export default MainPage;
