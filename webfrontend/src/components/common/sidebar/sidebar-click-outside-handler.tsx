import { useEffect } from "react";
import { SidebarClickOutsideHandlerProps } from "@/types/common/sidebar";

const SidebarClickOutsideHandler = ({
  activeModule,
  panelRef,
  sidebarRef,
  setActiveModule,
}: SidebarClickOutsideHandlerProps) => {
  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      // Case 1: Click outside both sidebar and panel → close active module
      if (
        activeModule &&
        panelRef.current &&
        sidebarRef.current &&
        !panelRef.current.contains(e.target as Node) &&
        !sidebarRef.current.contains(e.target as Node)
      ) {
        setActiveModule(null);
      }
      // Case 2: Click inside the panel → check if it’s a link
      else if (
        activeModule &&
        panelRef.current &&
        panelRef.current.contains(e.target as Node)
      ) {
        const target = e.target as HTMLElement;
        const link = target.closest("a");
        if (link) {
          // Delay closing so navigation is not interrupted
          setTimeout(() => {
            setActiveModule(null);
          }, 200);
        }
      }
    };

    if (activeModule) {
      document.addEventListener("mousedown", handleClickOutside);
      return () => {
        document.removeEventListener("mousedown", handleClickOutside);
      };
    }
  }, [activeModule, panelRef, sidebarRef, setActiveModule]);

  // No UI – purely behavioral component
  return null;
};

export default SidebarClickOutsideHandler;
