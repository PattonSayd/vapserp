import { IStockItem } from "@/types/api/stock-management";
import request from "../request";

export interface ITaxItem extends IStockItem {
  taxValue?: number;
}

export const PAGE_SIZE = 30;

export const getAllTaxes = async (page = 0): Promise<ITaxItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/tax/list");
  return res?.data?.content || [];
};