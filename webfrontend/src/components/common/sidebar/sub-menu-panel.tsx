"use client";
import { FC } from "react";
import Link from "next/link";
import Image from "next/image";
import { IModule } from "@/types/api/modules";
import { useModuleTabs } from "@/store/module-tabs";
import { SubmenuPanelProps } from "@/types/common/sidebar";

const SubmenuPanel: FC<SubmenuPanelProps> = ({
  activeModule,
  panelRef,
  isOpen,
  onClose,
}) => {
  const { addTab, setActiveTab } = useModuleTabs((state) => state);

  return (
    <div
      ref={panelRef}
      className={`absolute top-1 h-[70vh] w-3xl max-w-[900px] min-w-[340px] bg-base-700 shadow-sm rounded-sm overflow-auto z-50 animate-slide-in border border-base-300 transition-all duration-300 ${
        isOpen ? "left-65 opacity-100" : "left-13 opacity-0"
      }`}
    >
      {/* Header with module icon, name and close button */}
      <div className="p-4 border-b border-base-300 flex justify-between items-center sticky bg-base-700 top-0 z-10">
        <h3 className="font-bold text-base-content text-base tracking-wide flex items-center gap-2">
          <Image
            alt="Logo"
            width={16}
            height={16}
            loading="lazy"
            className="invert"
            src={"/icons/modules/" + activeModule?.icon + ".svg"}
          />
          {activeModule.displayName}
        </h3>
        <button
          onClick={onClose}
          className="text-base-500 bg-base-200 rounded-full w-5 h-5 flex items-center justify-center text-xs cursor-pointer"
          aria-label="Close submenu panel"
        >
          ✕
        </button>
      </div>

      {/* Submenu grid */}
      <div className="p-3 gap-6 grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 auto-rows-min">
        {activeModule.submenus?.map((submenu: IModule) => (
          <div key={submenu.id} className="mb-2">
            {/* If submenu has nested submenus, show header */}
            {submenu.submenus && submenu.submenus.length > 0 && (
              <div className="px-3 py-1 flex items-center gap-2 text-sm text-base-content font-semibold rounded bg-base-200/70 ">
                <Image
                  alt="Logo"
                  width={16}
                  height={16}
                  loading="lazy"
                  className="invert"
                  src={"/icons/modules/" + submenu?.icon + ".svg"}
                />
                <span>{submenu.displayName}</span>
              </div>
            )}

            {/* Nested submenu items */}
            <div className="flex flex-col gap-1 py-1">
              {submenu?.submenus?.map((sm) => {
                // Pass parent icon to nested items
                sm.icon = submenu.icon;
                
                return (
                  <Link
                    key={sm.id}
                    href="/modules" 
                    onClick={() => {
                      addTab(sm); // Add as new tab in module tabs store
                      setActiveTab(sm); // Set as active tab
                    }}
                    className="group flex items-center gap-2 px-3 py-2 text-xs rounded hover:bg-base-400"
                  >
                    <span className="truncate">{sm.displayName}</span>
                  </Link>
                );
              })}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};

export default SubmenuPanel;
