import request from "@/services/request";
import { EUnitType } from "@/enums/unit-types";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IUnit, IUnitType } from "@/types/api/stock-management/unit-definition-card";

export const PAGE_SIZE = 20;

const transformUnits = (items: IUnit[] = []): IStockItem[] =>
  items.map((item) => ({
    id: String(item.id),
    name: item.code || "",
    code: item.code,
    unitType: EUnitType[item.unitType as unknown as keyof typeof EUnitType],
    auditable: item.auditable,
  }));

export const getAllUnits = async ( page:number = 0, filters:IFilter[] = [] ): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get( options, "/api/unit/list");
  return transformUnits(res?.data?.content);
};

export const getAllUnitsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/unit/list");

  const content = transformUnits(res?.data?.content);

  return {
    content,
    page:
      res?.data?.page || {
        size: PAGE_SIZE,
        totalElements: content.length,
        totalPages: 1,
        number: page,
      },
  };
};



export const getAllStockUnits = async ( page:number = 0, filters:IFilter[] = [] ): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get( options, "/api/stock/stock-unit/list");
  
  return res?.data?.content || [];
};

export const getAllStockUnitsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/stock-unit/list");

  const content = res?.data?.content || [];

  return {
    content,
    page:
      res?.data?.page || {
        size: PAGE_SIZE,
        totalElements: content.length,
        totalPages: 1,
        number: page,
      },
  };
};

export const createNewUnit = async (values: IUnitType) => {
  return createNewData<IUnitType>({
    data: values,
    endpoint: "/api/unit",
    successMessage: "Unit created successfully!",
  });
};
