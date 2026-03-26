import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import IStoreBranchreateValues, { IStoreBranchResponse } from "@/types/api/sales-management/definition-cards/store-branch-definition-card-create";

export const PAGE_SIZE = 30;


export const getAllStoreBranches = async (page:number = 0,filters:IFilter[]=[]): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/customer/store-branch/list");

  const list: IStoreBranchResponse[] = res?.data?.content || [];

  return list.map((p) => ({
    ...p,
    representative: p.representative?.name || "",
    region: p.region?.name || "",
    customer: p.customer ? { ...p.customer } : { id: "", name: "" },
  }));
};


export const createNewStoreBranch = async (values: IStoreBranchreateValues) => {
  return createNewData<IStoreBranchreateValues>({
    data: values,
    endpoint: "/api/customer/store-branch",
    successMessage: "Store Branch created successfully!",
  });
};
