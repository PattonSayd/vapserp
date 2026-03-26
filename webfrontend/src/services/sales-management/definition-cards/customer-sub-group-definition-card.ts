import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ISubGroupApiResponse } from "@/types/api/stock-management/sub-group-definition-card";

export const PAGE_SIZE = 30;

export const getAllCustomerSubGroups = async (page:number = 0, filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/customer/sub-group/list");

  return (
    res?.data?.content.map((item: ISubGroupApiResponse) => ({
      id: item.id,
      name: item.name,
      mainGroupName: item.mainGroup?.name,
    })) || []
  );
};

export const createNewCustomerSubGroup = async (values: {
  name: string;
  mainGroupId: string;
}) => {
  return createNewData<{ name: string; mainGroupId: string }>({
    endpoint: "/api/customer/sub-group",
    data: values,
    successMessage: "Customer Sub group created successfully!",
  });
};
