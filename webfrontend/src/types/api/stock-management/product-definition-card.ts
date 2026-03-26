import { ITableProps } from "ka-table";
import { DisabledActions, ContextMenuAction } from "@/types/common/data-grid";
import { IFilter } from "@/types/api/stock-management";

export type RowId = string | number;

export interface IProduct {
  id?: string;
  stockId?: string;
  name?: string;
  code?: string;
  typeName?: string;
  shortName?: string;
  brandName?: string;
  foreignName?: string;
  canBelowZero?: boolean;
  weightProduct?: boolean;
  trackingByColor?: boolean;
  availableForSale?: boolean;
  availableForOrder?: boolean;
  availableForReturn?: boolean;
  serialNumberTracking?: boolean;
  availableForPurchase?: boolean;
  trackingPartialNumber?: boolean;
  brand?: { id: string; name: string };
  category?: { id: string; name: string };
  manufacturer?: { id: string; name: string };
  subGroup?: { id: string; name: string };
  mainGroup?: { id: string; name: string };
  barcodes:string;
}

export type FlattenedProduct = Omit<
  IProduct,
  "mainGroup" | "subGroup" | "manufacturer" | "category" | "brand"
> & {
  manufacturerName: string;
  subGroupName: string;
  mainGroupName: string;
  categoryName: string;
  brandName: string;
  barcodes: string;
};

export interface DataGridProps<
  T extends Record<string, unknown> & { id: RowId }
> {
  data: T[];
  loading?: boolean;
  hasMore?: boolean;
  maxHeight?: string;
  tableTitle?: string;
  fetchMore?: () => void;
  fetchAllData?: () => Promise<T[]>;
  transformData?: (data: T[]) => T[];
  rowReordering?: boolean;
  onAddClick?: () => void;
  isMultiSelect?: boolean;
  selectDisabled?: boolean;
  isGroupingEnabled?: boolean;
  columns?: ITableProps<T>["columns"];
  disabledActions?: DisabledActions;
  setSelectedItems?: (items: string | string[]) => void;
  selectedItems?: string | string[];
  rowKeyField?: string;
  editableColumns?: (keyof T)[];
  cellEditor?: {
    content?: (props: {
      column: { key: keyof T; title?: string };
      value: unknown;
      rowData: T;
      rowKeyValue: RowId;
    }) => React.ReactNode;
  };
  childComponents?: {
    cell?: {
      content?: (props: {
        column: { key: keyof T; title?: string };
        value: unknown;
        rowData: T;
        rowKeyValue: RowId;
      }) => React.ReactNode;
    };
  };
  onRowOrderChange?: (newOrder: T[]) => void;
  onCellEdit?: (rowId: RowId, columnKey: string, newValue: string) => void;
  contextMenuActions?: ContextMenuAction<T>[];
  setFilterState?: (filters: IFilter[]) => void;
  isColumnSearchEnabled?: boolean;
  initialFilters?: IFilter[];
  page?: number;
  setPage?: (page: number) => void;
  totalElements?: number;
  pageSize?: number;
  siblingCount?: number;
}

export interface IProductCreateValues {
  code: string;
  name: string;
  shortName: string;
  foreignName: string;
  type: number | string;
  mainGroupId: string;
  subGroupId: string;
  manufacturerId: string;
  categoryId: string;
  brandId: string;
  shelfId: string;
  supplierId: string;
  canBelowZero: boolean;
  weightProduct: boolean;
  oddOnly: boolean;
  useExpiredDate: boolean;
  minLevel: number;
  maxLevel: number;
  availableForOrder: boolean;
  availableForSale: boolean;
  availableForPurchase: boolean;
  availableForReturn: boolean;
  isDisabled: boolean;
  serialNumberTracking: boolean;
  trackingPartialNumber: boolean;
  trackingByColor: boolean;
  trackingBySize: boolean;
  colorGroupId: string;
  sizeGroupId: string;
  eTaxId: string;
  taxId: string;
  margin: number;
  stockUnits: ISelectedUnit[];
  barcodes?: ISelectedBarcodes[];
  prices?: ICreatePriceForStock[];
  warehouses?: IWarehouseParameterForAPI[];
}

export interface ISelectedUnit {
  id: string;
  unitId?: string;
  coefficient?: number;
  grossWeight?: number;
  netWeight?: number;
  capacity?: number;
  mainUnit?: boolean;
  code?: string;
  unitType?: string;
  type?: string;

  [key: string]: unknown;
}

export interface ISelectedBarcodes {
  id: string | number;
  barcode?: string;
  unitId: string;
  colorId: string;
  sizeId?: string;
  barcodeType: number | string;
  colorName?: string;
  sizeName?: string;
  unitName?: string;
  [key: string]: unknown;
}

export interface ICreateBarcodePropsForStock {
  selectedUnits: ISelectedUnit[] | [];
  selectedBarcodes: ISelectedBarcodes[] | [];
  setSelectedBarcodes: (barcodes: ISelectedBarcodes[]) => void;
  setFieldValue: (
    field: string,
    value: unknown,
    shouldValidate?: boolean | undefined
  ) => void;
}

export interface ICreatePriceForStock {
  priceTypeId: string;
  unitId: string;
  currencyId: string;
  price: string | null;
  priceTypeName?: string;
  unitName?: string;
  currencyName?: string;
}
export interface ICreatePricePropsForStock {
  selectedUnits: ISelectedUnit[] | [];
  selectedPrices: ICreatePriceForStock[];
  setSelectedPrices?: (prices: ICreatePriceForStock[]) => void;
  setFieldValue: (field: string, value: unknown) => void;
}

export interface ISelectedPrice {
  id: string | number;
  priceTypeId: string;
  unitId: string;
  currencyId: string;
  price: string | null;
  priceTypeName?: string;
  unitName?: string;
  currencyName?: string;
  [key: string]: unknown;
}

export interface IWarehouseParameter extends Record<string, unknown> {
  id: string;
  lineNumber: number;
  warehouseId: string;
  warehouseName: string;
  minLevel: number;
  maxLevel: number;
  availableOrder: boolean;
  availableSale: boolean;
  availableBuy: boolean;
  availableReturn: boolean;
}

export interface IWarehouseParameterForAPI {
  warehouseId: string;
  minLevel: number;
  maxLevel: number;
  availableForOrder: boolean;
  availableForSale: boolean;
  availableForPurchase: boolean;
  availableForReturn: boolean;
}

export interface WarehouseParametersProps {
  selectedWarehouseParameters: IWarehouseParameter[];
  setSelectedWarehouseParameters: (params: IWarehouseParameter[]) => void;
}