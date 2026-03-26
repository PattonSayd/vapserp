import { IModule } from "@/types/api/modules";

const searchMenu = (data: IModule[], term: string): IModule[] => {
  if (!Array.isArray(data) || term === null || term === undefined) return [];

  const q = term.trim().toLowerCase();
  if (q === "") { return flattenModules(data) }

  const results: IModule[] = [];

  const walk = (items: IModule[], parentIcon?: string) => {
    for (const item of items) {
      const itemName = (item.displayName || item.name || "")
        .toString()
        .toLowerCase();
      if (itemName.includes(q)) {
        const clone = { ...item };
        if (!clone.icon && parentIcon) clone.icon = parentIcon;
        results.push(clone);
      }

      if (Array.isArray(item.submenus) && item.submenus.length > 0) {
        walk(item.submenus, item.icon || parentIcon);
      }
    }
  };

  walk(data, undefined);

  return results;
};

const flattenModules = (data: IModule[]): IModule[] => {
  const out: IModule[] = [];
  const walk = (items: IModule[], parentIcon?: string) => {
    for (const item of items) {
      const clone = { ...item };
      if (!clone.icon && parentIcon) clone.icon = parentIcon;
      out.push(clone);
      if (Array.isArray(item.submenus) && item.submenus.length > 0) {
        walk(item.submenus, item.icon || parentIcon);
      }
    }
  };
  walk(data, undefined);
  return out;
};

export default searchMenu;
