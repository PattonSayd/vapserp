import request from "@/services/request";
import { AllUsageType } from "@/types/api/admin-panel/usage-type";

export const PAGE_SIZE = 30;
export const getAllusageType = async (page = 0): Promise<AllUsageType[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/project/list");
  return res?.data?.content || [];
};
