import request from "@/services/request";
import { IFilter, IStockItem } from "@/types/api/stock-management";

export const PAGE_SIZE = 30;

export const getAllCurrencies = async (page:number = 0,filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/currency/list"
  );
  return res?.data?.content || [];
};

