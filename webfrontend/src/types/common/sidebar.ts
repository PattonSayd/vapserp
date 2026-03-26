import { LucideIcon } from "lucide-react";
import { IModule } from "@/types/api/modules";
export interface RawModuleSection {
  id: string;
  name: string;
  icon: string;
  items: string[];
}

export interface RawModule {
  id: string;
  name: string;
  icon: string;
  sections: RawModuleSection[];
}

export interface Item {
  name: string;
  icon: LucideIcon;
}

export interface TransformedSection {
  id: string;
  name: string;
  icon: string;
  items: Item[];
}

export interface TransformedModule {
  id: string;
  name: string;
  icon: LucideIcon;
  sections: TransformedSection[];
}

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

export interface SidebarHeaderProps {
  isOpen: boolean;
  onToggle: () => void;
}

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