import request from "@/services/request";
import { GetAllBankAccount } from "@/types/api/admin-panel/bank-account";

export const PAGE_SIZE = 30;
export const getAllBankAccount = async (page = 0): Promise<GetAllBankAccount[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/bank-account/list");
  return res?.data?.content || [];
};
