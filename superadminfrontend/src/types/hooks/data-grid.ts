import { ITableProps } from "ka-table";
import { ReactNode, UIEvent } from "react";

export const LOAD_MORE_DATA = "LOAD_MORE_DATA";

type RowId = string | number;

export interface IFilter {
  column: string;
  value: string;
  operator: string;
}

interface DataGridProps<T extends Record<string, unknown> & { id: RowId }> {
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

export interface IStockItem extends Record<string, unknown> {
  id: string;
  name: string;
  code?: string;
  unitCode?: string;
}

export type { DataGridProps, RowId };

export type TableWrapperAttributes = {
  elementAttributes: () => {
    ref: (el: HTMLDivElement | null) => void;
    className: string;
    onScroll: (e: UIEvent<HTMLDivElement>) => void;
  };
};
export interface DropdownState<T> {
  x: number;
  y: number;
  visible: boolean;
  rowData: T | null;
  arrowOffset?: number;
  repositioned?: boolean;
}

export interface IColorPickerProps {
  value: string;
  onChange: (value: string) => void;
}

export type ColumnKey = string | number | symbol;

export interface BaseColumn {
  title?: string;
  key?: ColumnKey;
}

export type DisabledActions = {
  add?: boolean;
  filter?: boolean;
  print?: boolean;
  expand?: boolean;
  refresh?: boolean;
  search?: boolean;
  export?: boolean;
  columnVisibility?: boolean;
};
export interface TableActionsProps {
  placeholder?: string;
  onAddClick?: () => void;
  onFilterClick?: () => void;
  onPrintClick?: () => void;
  onExpandClick?: () => void;
  onRefreshClick?: () => void;
  onExportClick: (val: "pdf" | "csv" | "excel") => void;
  onSearch?: (value: string) => void;
  isFullscreen?: boolean;
  disabledActions?: DisabledActions;
  columns?: BaseColumn[];
  hiddenColumns?: Set<string | number>;
  onColumnVisibilityChange?: (
    columnKey: string | number,
    isVisible: boolean
  ) => void;
}
export interface ActionButton {
  icon: ReactNode;
  onClick?: () => void;
  disabled?: boolean;
  label: string;
}
export interface ActionButtonsProps {
  buttons: ActionButton[];
  isExportDisabled?: boolean;
}

export interface ContextMenuAction<T = Record<string, unknown>> {
  id?: string | number;
  title: string;
  action: (rowData: T, rowId: RowId) => void;
  disabled?: boolean;
  icon?: string;
}
export interface DataGridReadOnlyProps {
  tableTitle?: string;
  selectedItems: IStockItem[];
  onAddClick: () => void;
  isAddDisabled?: boolean;
  columns?: ITableProps<IStockItem>["columns"];
}
export interface TransformedDataItem extends Record<string, unknown> {
  roleName?: string;
  status?: string;
}
