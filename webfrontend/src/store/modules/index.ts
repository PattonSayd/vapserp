import { create } from "zustand";
import { IModule } from "@/types/api/modules";

interface ModulesState {
  modules: IModule[];
  setModules: (modules: IModule[]) => void;
}

export const useModules = create<ModulesState>((set) => ({
  modules: [],
  setModules: (modules) => set({ modules }),
}));
