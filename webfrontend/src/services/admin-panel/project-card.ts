import request from "@/services/request";
import { AllProject } from "@/types/api/admin-panel/project";

export const PAGE_SIZE = 30;
export const getAllProject = async (page = 0): Promise<AllProject[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/project/list");
  return res?.data?.content || [];
};
