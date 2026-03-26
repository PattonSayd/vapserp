import request from "../request";
import { IFilter } from "@/types/api/stock-management";

const PAGE_SIZE = 20;

export const getAllDocuments = async (document:string,page = 0, filters: IFilter[] = []) => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  
  const { data: res } = await request.get(options, "/api/movement/" + document + "/list");
  
  return res?.data;
};
