import SidebarItem from "./sidebar-item";
import { SidebarNavProps } from "@/types/common/sidebar";

const SidebarNav = ({
  modules,
  isOpen,
  activeModule,
  setActiveModule,
}: SidebarNavProps) => {

  return (
    <nav className="flex flex-col gap-2">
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
