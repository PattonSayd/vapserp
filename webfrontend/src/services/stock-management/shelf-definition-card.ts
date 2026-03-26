import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IShelfDefinitionCard } from "@/types/api/stock-management/shelf-definition-card";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 20;

export const getAllShelves = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/stock/shelf/list"
  );
  return res?.data?.content || [];
};

export const getAllShelvesWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/shelf/list");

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

export const createNewShelf = async (values: IShelfDefinitionCard) => {
  return createNewData<IShelfDefinitionCard>({
    data: values,
    endpoint: "/api/stock/shelf",
    successMessage: "Shelf created successfully!",
  });
};
