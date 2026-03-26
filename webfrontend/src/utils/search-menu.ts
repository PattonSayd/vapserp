import { IModule } from "@/types/api/modules";

const searchMenu = (data: IModule[], term: string): IModule[] => {
  const results: IModule[] = [];
  for (const menu of data) {
    if (Array.isArray(menu.submenus)) {
      for (const submenu of menu.submenus) {
        if (Array.isArray(submenu.submenus)) {
          for (const sm of submenu.submenus) {
            if (
              sm.displayName &&
              sm.displayName.toLowerCase().includes(term.toLowerCase())
            ) {
              sm.icon = submenu.icon;
              results.push(sm);
            }
          }
        }
      }
    }
  }
  return results;
};

export default searchMenu;
