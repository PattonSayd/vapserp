import { create } from "zustand";
interface OrganizationData {
  id?: string;
  // name?: string;
  companyName?: string;
  email?: string;
  taxType?: string;
  taxNumber?: string;
  licenseType?: string;
  plan?: string;
  selectedModules?: string[];
  otpCode?: string | null;
  phoneNumber?: string;
  adminPhoneNumber?: string;
  address?: string;
  sector?: string;
  adminPassword? :string,
  adminFullName?:string
}

interface OrganizationStore {
  data: OrganizationData;
  setData: (data: Partial<OrganizationData>) => void;
  clearData: () => void;
}

export const useOrganizationData = create<OrganizationStore>()(
  // delete persist
  (set) => ({
    data: {},
    setData: (newData) =>
      set((state) => ({ data: { ...state.data, ...newData } })),
    clearData: () => set({ data: {} }),
  })
);
