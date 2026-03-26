import request from "@/services/request";
import { AllCustomer } from "@/types/api/admin-panel/customer";

export const PAGE_SIZE = 30;
export const getAllCustomer = async (page = 0): Promise<AllCustomer[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/customer/list");
  return res?.data?.content || [];
};
