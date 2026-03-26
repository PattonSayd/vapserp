"use client";
import SidebarNav from "./sidebar-nav";
import SubmenuPanel from "./sub-menu-panel";
import { useModules } from "@/store/modules";
// import { getAllModules } from "@/services/modules";
import { IModule, IProps } from "@/types/api/modules";
import { useRef, useState, useEffect, useMemo } from "react";
import { TemporaryModules } from "@/consts/temporary-modules";
import SidebarClickOutsideHandler from "./sidebar-click-outside-handler";

const Sidebar = ({ isOpen }: IProps) => {
  // References for detecting outside clicks
  const panelRef = useRef<HTMLDivElement | null>(null);
  const sidebarRef = useRef<HTMLDivElement | null>(null);

  // Zustand store: extract setter for modules
  const setModules = useMemo(() => useModules.getState().setModules, []);

  // All available modules (from store)
  // const modules: IModule[] = useModules((state) => state?.modules) || [];

  // Track the currently active (selected) module
  const [activeModule, setActiveModule] = useState<IModule | null>(null);

  // Fetch modules on mount and update global store.
  useEffect(() => {
    const fetchModules = async () => {
      // const response = await getAllModules();
      // if (response) {
      //   setModules(response.data.data);
      // }
    };
    fetchModules();
  }, [setModules]);

  return (
    <div className="flex relative">
      <SidebarClickOutsideHandler
        activeModule={activeModule}
        panelRef={panelRef}
        sidebarRef={sidebarRef}
        setActiveModule={setActiveModule}
      />

      {/* Sidebar navigation (modules list) */}
      <div
        ref={sidebarRef}
        className={`bg-base-700 p-2 h-[calc(100vh-55px)] overflow-auto border-r border-base-300 shadow-xl transition-all duration-300 ${
          isOpen ? "w-64" : "w-12"
        }`}
      >
        <SidebarNav
          isOpen={isOpen}
          modules={TemporaryModules}
          activeModule={activeModule}
          setActiveModule={setActiveModule}
        />
      </div>

      {/* Render submenu panel if active module has submenus */}
      {activeModule?.submenus && activeModule.submenus.length > 0 && (
        <SubmenuPanel
          isOpen={isOpen}
          panelRef={panelRef}
          activeModule={activeModule}
          onClose={() => setActiveModule(null)}
        />
      )}
    </div>
  );
};

export default Sidebar;
