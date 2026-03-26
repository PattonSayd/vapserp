import request from "../request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ICreatePriceListPayload } from "@/types/api/stock-management/price-list-definition-card";

export const PAGE_SIZE = 20;

export const getAllPriceTypes = async (page:number = 0,filters:IFilter[] = []): Promise<IStockItem[]> => {
  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: PAGE_SIZE },
    "/api/price/price-type/list"
  );
  return res?.data?.content || [];
};

export const getAllPriceTypesWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const { data: res } = await request.get(
    { globalOperator: "AND", filters, page, size: PAGE_SIZE },
    "/api/price/price-type/list"
  );
  return {
    content: res?.data?.content || [],
    page:
      res?.data?.page || {
        size: PAGE_SIZE,
        totalElements: res?.data?.content?.length || 0,
        totalPages: 1,
        number: page,
      },
  };
};

export const createNewPriceType = async (values: ICreatePriceListPayload) => {
  return createNewData<ICreatePriceListPayload>({
    data: values,
    endpoint: "/api/price/price-type",
    successMessage: "Price type created successfully!",
  });
};