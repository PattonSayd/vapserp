import request from "@/services/request";
import { EBarcodeType } from "@/enums/barcode-types";
import { createNewData } from "@/utils/create-new-data";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import IBarcodereateValues from "@/types/api/stock-management/barcode-definition-card-create";

export const PAGE_SIZE = 30;

export const getAllBarcodes = async (page:number = 0,filters:IFilter[]=[]): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/stock/barcode/list");

  const data = res.data.content = res.data.content.map((item:IBarcodereateValues) => {
    item.barcodeType = EBarcodeType[item.barcodeType as unknown as keyof typeof EBarcodeType];
    return item;
  });
  return data || [];
};

export const getAllBarcodesWithPagination = async (
  page = 0,
  filters: IFilter[] = []
): Promise<{ content: IStockItem[]; page: IPaginationPageProps }> => {
  const options = { globalOperator: "AND", filters, page, size: 20 };
  const { data: res } = await request.get(options, "/api/stock/barcode/list");
  const content =
    res?.data?.content?.map((item: IBarcodereateValues) => ({
      ...item,
      barcodeType: EBarcodeType[
        item.barcodeType as unknown as keyof typeof EBarcodeType
      ],
    })) || [];

  return {
    content,
    page: res?.data?.page || {
      size: PAGE_SIZE,
      totalElements: content.length,
      totalPages: 1,
      number: page,
    },
  };
};

export const createNewBarcode = async (values: IBarcodereateValues) => {
  return createNewData<IBarcodereateValues>({
    data: values,
    endpoint: "/api/stock/barcode",
    successMessage: "Barcode created successfully!",
  });
};
