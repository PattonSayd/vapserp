import { create } from "zustand";
import { ModulesState } from "@/types/api/modules";

export const useModules = create<ModulesState>((set) => ({
  modules: [],
  setModules: (modules) => set({ modules }),
}));
