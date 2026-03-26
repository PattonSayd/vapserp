import request from "@/services/request";
import { IFilter } from "@/types/api/stock-management";
import { createNewData } from "@/utils/create-new-data";
import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";
import { IProduct, FlattenedProduct, IProductCreateValues } from "@/types/api/stock-management/product-definition-card";
import { IPaginationPageProps } from "@/types/ui/pagination";

export const PAGE_SIZE = 50;

export const getAllProducts = async (page:number = 0,filters:IFilter[] = []): Promise<FlattenedProduct[]> => {
  
  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: PAGE_SIZE },
    "/api/stock/list"
  );

  const list: IProduct[] = res?.data?.content || [];
  return list.map((p) => ({
    ...p,
    id: p.id || p.stockId || "",
    barcodes: p.barcodes?.split(";")[0],
    brandName: p.brand?.name || "",
    categoryName: p.category?.name || "",
    subGroupName: p.subGroup?.name || "",
    mainGroupName: p.mainGroup?.name || "",
    manufacturerName: p.manufacturer?.name || "",
  }));
};

export const getProductById = async (id: string): Promise<ISelectedProductForTransferEntry> => {
  const { data: res } = await request.getById(`/api/stock/${id}`);
  return res?.data;
};

export const createNewProduct = async (values: IProductCreateValues) => {
  return createNewData<IProductCreateValues>({
    data: values,
    endpoint: "/api/stock",
    successMessage: "Product created successfully!",
  });
};

export const getAllProducts2 = async (page:number = 0,filters:IFilter[] = []): Promise<{ content: FlattenedProduct[]; page: IPaginationPageProps }> => {

  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: 20 },
    "/api/stock/list"
  );

  const list: IProduct[] = res?.data?.content || [];
  const flattenedList = list.map((p) => ({
    ...p,
    id: p.id || p.stockId || "",
    barcodes: p.barcodes?.split(";")[0],
    brandName: p.brand?.name || "",
    categoryName: p.category?.name || "",
    subGroupName: p.subGroup?.name || "",
    mainGroupName: p.mainGroup?.name || "",
    manufacturerName: p.manufacturer?.name || "",
  }));

  return { content: flattenedList, page: res?.data?.page};
};
