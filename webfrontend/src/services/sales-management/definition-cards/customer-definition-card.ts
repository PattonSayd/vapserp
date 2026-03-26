import request from "@/services/request";
import { IStockItem } from "@/types/api/sales-management/definition-cards";
import { FlattenedCustomer, ICustomer, ICustomerCreateValues } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { IFilter } from "@/types/api/stock-management";
import { createNewData } from "@/utils/create-new-data";
import { ECustomerPartyType, ECustomerBusinessType } from "@/enums/customer";
import { EAreaType } from "@/enums/area-type";
import { IArea, IAreaListItem } from "@/types/api/sales-management/definition-cards/area-definition-card";

export const PAGE_SIZE = 50;

export const getAllCustomer = async (page:number = 0,filters:IFilter[] = []): Promise<FlattenedCustomer[]> => {
  
  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: PAGE_SIZE },
    "/api/customer/list"
  );

  const list: ICustomer[] = res?.data?.content || [];

  return list.map((p) => ({
    ...p,
    currency: p.currency?.name || "",
    representative: p.representative?.name || "",
    subGroup: p.subGroup?.name || "",
    mainGroup: p.mainGroup?.name || "",
    region: p.region?.name || "",
    priceType: p.priceType?.name || "",
    omvTaxType:p.omvTaxType?.name || "",
    partyType: p.partyType !== undefined ? ECustomerPartyType[Number(p.partyType)] : "",
    businessType: p.businessType !== undefined ? ECustomerBusinessType[Number(p.businessType)] : ""
  }));
};

export const createNewCustomer = async (values: ICustomerCreateValues) => {
  return createNewData<ICustomerCreateValues>({
    data: values,
    endpoint: "/api/customer",
    successMessage: "Customer created successfully!",
  });
};





export const getAllAreas = async (page = 0, filters: IFilter[] = []): Promise<IAreaListItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/area/list"
  );
  const list: IArea[] = res?.data?.content || [];
  
  return list.map((area) => ({
    id: area.id,
    name: area.name,
    code: area.code,
    parentId: area.parentId,
    description: area.description,
    areaType: area.areaType !== undefined ? EAreaType[Number(area.areaType)] : "",
  }));
};

export const getAllRepresentatives = async (page = 0): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/employee/list"
  );
  return res?.data?.content || [];
};

export const getAllDetailKeys = async (): Promise<IStockItem[]> => {
  const { data: res } = await request.getById("/api/customer/additional-detail-keys");
  return res || [];
};
