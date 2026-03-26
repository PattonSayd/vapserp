import request from "@/services/request";
import { IStockItem } from "@/types/api/sales-management/definition-cards";
import { IFilter } from "@/types/api/stock-management";
import { createNewData } from "@/utils/create-new-data";
import { FlattenedService, IService, IServiceCreateValues } from "@/types/api/service-expence-management/definition-cards/service-definition-card";
import { ISubGroupApiResponse } from "@/types/api/stock-management/sub-group-definition-card";

export const PAGE_SIZE = 50;

export const getAllService = async (page:number = 0,filters:IFilter[] = []): Promise<FlattenedService[]> => {
  
  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: PAGE_SIZE },
    "/api/service-item/list"
  );

  const list: IService[] = res?.data?.content || [];

  return list.map((p) => ({
    id: p.id,
    name: p.name || "",
    foreignName: p.foreignName || "",
    taxCode: p.taxCode || "",
    tax: p.tax?.name || "",
    accounting: p.accounting?.name || "",
    unit: p.unit?.name || "",
    mainGroup: p.mainGroup?.name || "",
    subGroup: p.subGroup?.name || "",
  }));
};

export const createNewService = async (values: IServiceCreateValues) => {
  return createNewData<IServiceCreateValues>({
    data: values,
    endpoint: "/api/service-item",
    successMessage: "Service created successfully!",
  });
};


export const getAllServiceSubGroups = async (page:number = 0, filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/service-item/sub-group/list");

  return (
    res?.data?.content.map((item: ISubGroupApiResponse) => ({
      id: item.id,
      name: item.name,
      mainGroupName: item.mainGroup?.name,
    })) || []
  );
};


export const getAllAccountingCodes = async (page = 0): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/accounting-account/list"
  );
  return res?.data?.content || [];
};
