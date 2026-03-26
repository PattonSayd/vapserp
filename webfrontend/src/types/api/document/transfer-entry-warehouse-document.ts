import { IStockItem } from "../stock-management";
export interface CellProjectModalProps {
  open: boolean;
  setOpen: (open: boolean) => void;
  projectsData: IStockItem[];
  projectLoading: boolean;
  fetchMoreProjects: () => void;
  currentEditingRow: number | null;
  setCurrentEditingRow: (row: number | null) => void;
  selectedProducts: ISelectedProductForTransferEntry[];
  setSelectedProducts: React.Dispatch<
    React.SetStateAction<ISelectedProductForTransferEntry[]>
  >;
}

export interface CellResponsibilityCenterModalProps {
  open: boolean;
  setOpen: (open: boolean) => void;
  responsibilityCentersData: IStockItem[];
  responsibilityCenterLoading: boolean;
  fetchMoreResponsibilityCenters: () => void;
  currentEditingRow: number | null;
  setCurrentEditingRow: (row: number | null) => void;
  selectedProducts: ISelectedProductForTransferEntry[];
  setSelectedProducts: React.Dispatch<
    React.SetStateAction<ISelectedProductForTransferEntry[]>
  >;
}

export interface CellWarehouseModalProps {
  open: boolean;
  setOpen: (open: boolean) => void;
  warehousesData: IStockItem[];
  warehouseLoading: boolean;
  fetchMoreWarehouses: () => void;
  currentEditingRow: number | null;
  setCurrentEditingRow: (row: number | null) => void;
  selectedProducts: ISelectedProductForTransferEntry[];
  setSelectedProducts: React.Dispatch<
    React.SetStateAction<ISelectedProductForTransferEntry[]>
  >;
}

export interface CellUnitModalProps {
  open: boolean;
  setOpen: (open: boolean) => void;
  unitData: IStockItem[];
  currentEditingRow: number | null;
  setCurrentEditingRow: (row: number | null) => void;
  selectedProducts: ISelectedProductForTransferEntry[];
  setSelectedProducts: React.Dispatch<
    React.SetStateAction<ISelectedProductForTransferEntry[]>
  >;
}

export interface ISelectedProductForTransferEntry
  extends Record<string, unknown> {
  // Core identifiers
  id: string;
  lineNumber?: number;
  productId?: string;
  colorGroup?: {
    id: string;
    name?: string;
  };
  sizeGroup?: {
    id: string;
    name?: string;
  };

  code?: string; // Used in handleSelectProduct
  name?: string; // Used in handleSelectProduct
  quantity?: number | string;
  unitPrice?: number | string;
  amount?: number | string;
  subTotal?: number;
  netAmount?: number;
  netWeight?: number;

  // Unit information
  stockUnitId?: string;
  stockUnitName?: string;
  units?: IStockItem[]; // Used in CellUnitModal

  // Warehouse information
  warehouseId?: string;
  warehouseName?: string;
  toWarehouseId?: string; // Seems redundant with warehouseId
  toWarehouseName?: string; // Seems redundant with warehouseName

  // Project information
  projectId?: string;
  projectName?: string;

  // Responsibility center
  responsibilityCenterId?: string;
  responsibilityCenterName?: string;

  // Additional fields
  deliveryDate?: string;
  batchId?: string;
  expenseId?: string;
  comment?: string;
  lineDescription?: string; // Seems redundant with comment

  // Arrays for variants
  serialNumbers?: string[];
  colors?: { id: string; name?: string; count: number }[];
  sizes?: { id: string; name?: string; count: number }[];

  trackingByColor?: boolean;
  trackingBySize?: boolean;
  trackingPartialNumber?: string;
}

export interface IPayloadForTransferEntryDocument {
  documentSerial: string;
  documentDate: string;
  externalDocumentNumber: string;
  externalDocumentDate: string;
  details: ITransferEntryDetail[];
}

export interface ITransferEntryDetail {
  lineNumber: number;
  productId: string;
  toWarehouseId: string;
  quantity: number;
  stockUnitId: string;
  unitPrice: number;
  subTotal: number;
  netAmount: number;
  batchId: string;
  responsibilityCenterId: string;
  projectId: string;
  lineDescription: string;
  serialNumbers: string[];
  colors: { id: string; name?: string; count: number }[];
  sizes: { id: string; name?: string; count: number }[];
}


export interface ICreateTransferEntryWarehouseDocumentProps {
  mode?: string;
  warehouseId: string | null;
  setSelectedUnitId?: (id: string) => void;
  setSelectedProductId: (id: string) => void;
  setSelectedCurrency?: (id: string | null) => void;
  handleSelectProduct: (data: object) => void;
  projectId: string | null;
  responsibilityCenterId: string | null;
}


