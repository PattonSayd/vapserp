"use client";

import { useEffect, useRef } from "react";
import SidebarItem from "./sidebar-item";
import { SidebarNavProps } from "@/types/common/sidebar";

const SidebarNav = ({
  modules,
  isOpen,
  activeModule,
  setActiveModule,
}: SidebarNavProps) => {
  const navRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (navRef.current && !navRef.current.contains(event.target as Node)) {
        setActiveModule(null);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);
    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, [setActiveModule]);

  return (
    <nav ref={navRef} className="flex flex-col gap-2">
      {Array.isArray(modules) &&
        modules.map((module) => (
          <SidebarItem
            key={module.id}
            module={module}
            isOpen={isOpen}
            isActive={activeModule?.id === module.id}
            onClick={() =>
              setActiveModule(activeModule?.id === module.id ? null : module)
            }
          />
        ))}
    </nav>
  );
};

export default SidebarNav;
