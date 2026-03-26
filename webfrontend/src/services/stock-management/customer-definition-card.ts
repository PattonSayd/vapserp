import request from "@/services/request";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 20;

export const getAllCustomers = async (page:number = 0,filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/customer/list"
  );
  return res?.data?.content || [];
};

export const getAllCustomersWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/customer/list");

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
