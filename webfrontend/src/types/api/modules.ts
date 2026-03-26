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
