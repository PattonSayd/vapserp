import { IModule } from "@/types/api/modules";

export interface SearchDropdownProps {
  open: boolean;
  results: IModule[];
  onSelect: (item: IModule) => void;
  dropdownRef: React.RefObject<HTMLDivElement | null>;
}

export type SidebarNavProps = {
  modules: IModule[];
  isOpen: boolean;
  activeModule: IModule | null;
  setActiveModule: (module: IModule | null) => void;
};

export type SidebarClickOutsideHandlerProps = {
  activeModule: IModule | null;
  panelRef: React.RefObject<HTMLDivElement | null>;
  sidebarRef: React.RefObject<HTMLDivElement | null>;
  setActiveModule: (module: IModule | null) => void;
};

export interface SubmenuPanelProps {
  activeModule: IModule;
  panelRef: React.RefObject<HTMLDivElement | null>;
  isOpen: boolean;
  onClose: () => void;
}

export interface SidebarItemProps {
  module: IModule;
  isOpen: boolean;
  isActive: boolean;
  onClick: () => void;
}
export interface ExtendedSearchDropdownProps extends SearchDropdownProps {
  activeIndex?: number;
}