export interface IModule {
  id?: string;
  url?: string;
  icon?: string;
  name?: string;
  type?: string;
  displayName?: string;
  submenus?: IModule[];
  parentId?: null | string;
}

export interface IProps {
  isOpen: boolean;
}

export interface ModulesStateTabs {
  tabs: IModule[];
  activeTab: IModule | null;
  addTab: (tab: IModule) => void;
  setTabs: (tabs: IModule[]) => void;
  setActiveTab: (tab: IModule | null) => void;
}

export interface ModulesState {
  modules: IModule[];
  setModules: (modules: IModule[]) => void;
}
