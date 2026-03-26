import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IColor } from "@/types/api/stock-management/color-group-definition-card";

export const PAGE_SIZE = 20;

export const getAllColors = async (
  page = 0,
  filters: IFilter[] = []
): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/color/list");
  return res?.data?.content || [];
};

export const getAllColorsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/color/list");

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

export const createNewColor = async (values: IColor) => {
  return createNewData<IColor>({
    data: values,
    endpoint: "/api/color",
    successMessage: "Color created successfully!",
  });
};