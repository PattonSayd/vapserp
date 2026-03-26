import request from "@/services/request";
import { AllCashAccount } from "@/types/api/admin-panel/cash-accounts";

export const PAGE_SIZE = 30;
export const getAllCashAccount = async ( page = 0 ): Promise<AllCashAccount[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/cash-account/list");
  return res?.data?.content || [];
};
