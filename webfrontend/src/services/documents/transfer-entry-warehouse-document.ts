import request from "../request";
import { IBaseDocument } from "@/types/api/document";
import { IFilter } from "@/types/api/stock-management";
import { createNewData } from "@/utils/create-new-data";
import { IPayloadForTransferEntryDocument } from "@/types/api/document/transfer-entry-warehouse-document";

export const PAGE_SIZE = 30;

export const getAllWarehouseEntries = async (page = 0, filters: IFilter[] = []): Promise<IBaseDocument[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/movement/warehouse-entry/list");
  return res?.data?.content || [];
};

export const getWareHouseTransferById = async (id: string): Promise<IBaseDocument> => {
  const { data: res } = await request.getById(`/api/movement/warehouse-entry/${id}`);
  
  return res?.data;
};

export const createNewWarehouseEntry = async (values: IPayloadForTransferEntryDocument) => {
  return createNewData<IPayloadForTransferEntryDocument>({
    data: values,
    endpoint: "/api/movement/warehouse-entry",
    successMessage: "Document created successfully!",
  });
};


export const updateWarehouseEntry = async (id: string, options:unknown) => {
  const { data: res } = await request.patch(`/api/movement/warehouse-entry/${id}`, options);
  return res
};




