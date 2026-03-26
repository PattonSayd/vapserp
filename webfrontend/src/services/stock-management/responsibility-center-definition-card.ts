import { IStockItem } from "@/types/api/stock-management";
import request from "../request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter } from "@/types/api/stock-management";
export const PAGE_SIZE = 30;


export const getAllResponsibilityCenter = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
    const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/responsibility-center/list");
  return res?.data?.content || [];
};


export const createNewResponsibilityCenter = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    data: values,
    endpoint: "/api/responsibility-center",
    successMessage: "Responsibility Center created successfully!",
  });
};