import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ISubGroupApiResponse } from "@/types/api/stock-management/sub-group-definition-card";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 20;

const mapSubGroupResponse = (item: ISubGroupApiResponse): IStockItem => ({
  id: String(item.id),
  name: item.name,
  mainGroupName: item.stockMainGroup?.name,
});

export const getAllSubGroups = async (page:number = 0, filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/sub-group/list");

  return res?.data?.content?.map(mapSubGroupResponse) || [];
};

export const getAllSubGroupsWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/sub-group/list");

  const content = res?.data?.content?.map(mapSubGroupResponse) || [];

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

export const createNewSubGroup = async (values: {
  name: string;
  mainGroupId: string;
}) => {
  return createNewData<{ name: string; mainGroupId: string }>({
    endpoint: "/api/stock/sub-group",
    data: values,
    successMessage: "Sub group created successfully!",
  });
};
