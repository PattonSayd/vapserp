import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, ISingleDataResponse, IStockItem } from "@/types/api/stock-management";

export const PAGE_SIZE = 20;

export const getAllColorGroups = async (page:number = 0, filters:IFilter[] = []) => {
  const { data: res } = await request.get(
    { globalOperator: "AND", filters, page, size: PAGE_SIZE },
    "/api/color-group/list"
  );
  return res?.data?.content || [];
};

export const getAllColorGroupsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const { data: res } = await request.get(
    { globalOperator: "AND", filters, page, size: PAGE_SIZE },
    "/api/color-group/list"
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

export const getColorGroupById = async (id: string) => {
  const { data: res } = await request.getById(`/api/color-group-details/getByColorGroupId/${id}`);
  return res?.data;
}

export const createNewColorGroup = async (values: ISingleDataResponse) => {
  return createNewData<ISingleDataResponse>({
    data: values,
    endpoint: "/api/color-group",
    successMessage: "Color group created successfully!",
  });
};
