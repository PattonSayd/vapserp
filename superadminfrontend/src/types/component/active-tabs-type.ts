export interface Tab {
  id: number;
  label: string;
  icon: React.ReactNode;
}

export interface TabNavigationProps {
  tabs: Tab[];
  activeTab: number;
  onTabChange: (tabId: number) => void;
}
