import { IFilter, IStockItem } from "@/types/api/stock-management";

export interface IColor {
  name: string;
  hexCode: string;
}

export interface IColorGroupCreateModalProps {
  open: boolean;
  onCreated?: () => void;
  setOpen: (v: boolean) => void;
}

export interface ISelectedColorsGridProps {
  isAddDisabled: boolean;
  selectedColors: IStockItem[];
  onOpenColorModal: () => void;
  setSelectedColors: React.Dispatch<React.SetStateAction<IStockItem[]>>;
}

export interface IColorGroupListProps {
  loading: boolean;
  onAddClick: () => void;
  data: IStockItem[];
  page: number;
  pageSize: number;
  totalElements: number;
  setPage: (page: number) => void;
  onFilterChange: (filters: IFilter[]) => void;
}

export interface IColorGroupFormValues {
  name?: string;
  groupId?: string;
  colorIds?: string[];
}

export interface IColorGroupModalProps {
  open: boolean;
  data: IStockItem[];
  isAddDisabled: boolean;
  onOpenColorModal: () => void;
  selectedColors: IStockItem[];
  onOpenCreateModal: () => void;
  setOpen: (v: boolean) => void;
  setIsAddDisabled: (v: boolean) => void;
  onSubmit: (values: IColorGroupFormValues) => Promise<void>;
  setSelectedColors: React.Dispatch<React.SetStateAction<IStockItem[]>>;
}

