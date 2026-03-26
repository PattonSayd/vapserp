import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IStockItem } from "@/types/api/stock-management";

export const PAGE_SIZE = 30;

export const getAllCustomerMainGroups = async (page = 0): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/customer/main-group/list"
  );
  return res?.data?.content || [];
};

export const createNewCustomerMainGroup = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    data: values,
    endpoint: "/api/customer/main-group",
    successMessage: "Customer Main group created successfully!",
  });
};
