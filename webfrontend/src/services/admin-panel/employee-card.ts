import request from "@/services/request";
import { AllEmployee } from "@/types/api/admin-panel/employee";

export const PAGE_SIZE = 30;
export const getAllEmployee = async (page = 0): Promise<AllEmployee[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/project/list");
  return res?.data?.content || [];
};
