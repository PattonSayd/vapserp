import request from "@/services/request";

export const PAGE_SIZE = 30;
export const getAllDefaultCurrency = async (page = 0): Promise<[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/currency/list");
  return res?.data?.content || [];
};