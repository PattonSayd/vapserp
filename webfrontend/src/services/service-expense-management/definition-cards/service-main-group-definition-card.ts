import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IStockItem } from "@/types/api/stock-management";

export const PAGE_SIZE = 30;

export const getAllServiceMainGroups = async (page = 0): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/service-item/main-group/list"
  );
  return res?.data?.content || [];
};

export const createNewServiceMainGroup = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    data: values,
    endpoint: "/api/service-item/main-group",
    successMessage: "Service Main group created successfully!",
  });
};
