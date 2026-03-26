import { IStockItem } from "@/types/api/stock-management";
import request from "../request";

export const PAGE_SIZE = 30;


export const getAllProjects = async (page = 0): Promise<IStockItem[]> => {
    const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/project/list");
  return res?.data?.content || [];
};