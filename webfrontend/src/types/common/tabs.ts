import { IModule } from "@/types/api/modules";

export interface ITabButtonProps {
  tab: IModule;
  isActive: boolean;
  onRemove: () => void;
}

export interface ITabContentProps {
  tabKey: string;
}

export interface IInternalTab {
  key: number;
  name: string;
  component: React.ReactNode;
  disabled?: boolean;
  title?: string;
}

export interface IInternalTabsProps {
  activeTab: number;
  tabs: IInternalTab[];
  setActiveTab: (tabKey: number) => void;
}
