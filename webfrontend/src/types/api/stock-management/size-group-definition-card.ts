import { IFilter, IStockItem } from "@/types/api/stock-management";
export interface ISizeGroupCreateModalProps {
  open: boolean;
  onCreated?: () => void;
  setOpen: (open: boolean) => void;
}

export interface ISizeGroupListProps {
  data: IStockItem[] | undefined;
  loading: boolean;
  onAddClick: () => void;
  page: number;
  pageSize: number;
  totalElements: number;
  setPage: (page: number) => void;
  onFilterChange: (filters: IFilter[]) => void;
}

export interface ISizeSelectionModalProps {
  open: boolean;
  sizesLoading: boolean;
  onConfirm: () => void;
  fetchMoreSizes: () => void;
  selectedSizes: IStockItem[];
  setOpen: (v: boolean) => void;
  sizes: IStockItem[];
  setSelectedSizeIds: React.Dispatch<React.SetStateAction<string[]>>;
}

export interface ISelectedSizesGridProps {
  isAddDisabled: boolean;
  selectedSizes: IStockItem[];
  onOpenSizeModal: () => void;
  setSelectedSizes: React.Dispatch<React.SetStateAction<IStockItem[]>>;
}

export interface ICreateSizeGroupModalWrapperProps {
  open: boolean;
  onCreated: () => void;
  setOpen: (v: boolean) => void;
}

export interface ICreateSizeGroupSubmitProps {
  name?: string;
  groupId?: string;
  sizeIds?: string[];
}

export interface ISizeGroupModalProps {
  open: boolean;
  data: IStockItem[];
  isAddDisabled: boolean;
  onOpenSizeModal: () => void;
  selectedSizes: IStockItem[];
  onOpenCreateModal: () => void;
  setOpen: (v: boolean) => void;
  setIsAddDisabled: (v: boolean) => void;
  setSelectedSizes: React.Dispatch<React.SetStateAction<IStockItem[]>>;
  onSubmit: (values: ICreateSizeGroupSubmitProps) => Promise<void>;
}


export interface ISizeGroupOption {
  name: string;
  id: string;
  code: string;
}