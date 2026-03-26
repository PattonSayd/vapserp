import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 20;

export const getAllManufacturers = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/stock/manufacturer/list"
  );
  return res?.data?.content || [];
};

export const getAllManufacturersWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/manufacturer/list");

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

export const createNewManufacturer = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    endpoint: "/api/stock/manufacturer",
    data: values,
    successMessage: "Manufacturer created successfully!",
  });
};
