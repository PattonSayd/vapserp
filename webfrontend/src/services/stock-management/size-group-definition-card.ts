import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ISingleDataResponse } from "@/types/api/stock-management";

export const PAGE_SIZE = 20;

export const getAllSizeGroups = async (
  page:number = 0,
  filters:IFilter[] = []
): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/stock/size-group/list"
  );
  return res?.data?.content || [];
};

export const getAllSizeGroupsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/size-group/list");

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

export const getSizeGroupById = async (id: string) => {
  const { data: res } = await request.getById(`/api/stock/size-group-detail/getBySizeGroupId/${id}`);
  return res?.data;
}

export const createNewSizeGroup = async (values: ISingleDataResponse) => {
  return createNewData<ISingleDataResponse>({
    data: values,
    endpoint: "/api/stock/size-group",
    successMessage: "Ölçü qrupu yaradıldı!",
  });
};