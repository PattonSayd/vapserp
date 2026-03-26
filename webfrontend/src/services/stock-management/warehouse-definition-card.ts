import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IWarehouseDefinitionCard } from "@/types/api/stock-management/warehouse-definition-card";

export const PAGE_SIZE = 20;

export const getAllWarehouses = async (page = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/warehouse/list"
  );
  return res?.data?.content || [];
};

export const getAllWarehousesWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/warehouse/list");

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

export const createNewWarehouse = async (values: IWarehouseDefinitionCard) => {
  return createNewData<IWarehouseDefinitionCard>({
    data: values,
    endpoint: "/api/warehouse",
    successMessage: "Warehouse created successfully!",
  });
};
