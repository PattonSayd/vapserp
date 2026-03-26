import request from "@/services/request";
import { ModulesResponseNodules } from "@/types/api/admin-panel/roles";

export const PAGE_SIZE = 30;
export const getAllModules = async (): Promise<ModulesResponseNodules> => {
  const { data: res } = await request.getById("/api/admin/role/modules");
  return res?.data || [];
};
