import { create } from "zustand";
import { ModulesStateTabs } from "@/types/api/modules";

export const useModuleTabs = create<ModulesStateTabs>((set, get) => ({
  tabs: [],
  activeTab: null,
  addTab: (tab) => {
    const { tabs } = get();
    // Skip if tab already exists
    if (tabs.some((t) => t.id === tab.id)) return;

    // Limit check: max 10 tabs
    if (tabs.length >= 10) {
      alert("You cannot open more than 10 tabs!");
      return; // Do not add or change activeTab
    }

    set({
      tabs: [...tabs, tab],
      activeTab: tab, // Make the new tab active
    });
  },

  /** Replace the entire list of tabs */
  setTabs: (tabs) => set({ tabs }),
  setActiveTab: (tab) => {
    const { tabs } = get();

    if (tab && tabs.some((t) => t.id === tab.id)) {
      set({ activeTab: tab });
    } else if (tab === null) {
      set({ activeTab: null });
    }
    // Ignore invalid tabs
  },
}));
