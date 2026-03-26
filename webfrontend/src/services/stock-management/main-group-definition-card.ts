import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 20;

export const getAllMainGroups = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/stock/main-group/list"
  );
  return res?.data?.content || [];
};

export const getAllMainGroupsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/main-group/list");

  return {
    content: res?.data?.content || [],
    page: res?.data?.page || {
      size: PAGE_SIZE,
      totalElements: res?.data?.content?.length || 0,
      totalPages: 1,
      number: page,
    },
  };
};

export const createNewMainGroup = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    data: values,
    endpoint: "/api/stock/main-group",
    successMessage: "Main group created successfully!",
  });
};
