import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ISingleDataResponse } from "@/types/api/stock-management";

export const PAGE_SIZE = 20;

export const getAllSize = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/size/list");
  return res?.data?.content || [];
};

export const getAllSizesWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/size/list");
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

export const createNewSize = async (values: ISingleDataResponse) => {
  return createNewData<ISingleDataResponse>({
    data: values,
    endpoint: "/api/stock/size",
    successMessage: "Ölçü yaradıldı!",
  });
};