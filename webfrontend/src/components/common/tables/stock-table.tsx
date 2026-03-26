import React from "react";
import DataGrid from "../data-grid";
import { stockTableColumns } from "@/consts/table-columns";
import { IPaginationPageProps } from "@/types/ui/pagination";
import { FlattenedProduct } from "@/types/api/stock-management/product-definition-card";
import { getAllProducts2 } from "@/services/stock-management/product-definition-card";
import GenericModal from "../modal/generic-modal";
import { IFilter } from "@/types/api/stock-management";

interface IProps {
  onAddClick?: () => void;
  isGroupingEnabled?: boolean;
  selectDisabled?: boolean;
  disabledActions?: {
    add?: boolean;
    edit?: boolean;
    delete?: boolean;
  };
  selectedItems?: string | string[];
  setSelectedItems?: React.Dispatch<React.SetStateAction<string | string[]>>;
  isColumnSearchEnabled?: boolean;
  
  // Modal props
  withModal?: boolean;
  modalOpen?: boolean;
  setModalOpen?: (open: boolean) => void;
  modalTitle?: string;
  modalSize?: "sm" | "md" | "lg" | "xl" | "full";
    isMultiSelect?: boolean;
    maxHeight?: string | number;
}

type DataGridProduct = FlattenedProduct & { id: string };

const StockTable = ({
  onAddClick,
  isGroupingEnabled = false,
  selectDisabled = true,
  disabledActions,
  selectedItems,
  setSelectedItems,
  isColumnSearchEnabled = true,
  withModal = false,
  modalOpen = false,
  setModalOpen = () => {},
  modalTitle = "Select Product",
  modalSize = "xl",
  isMultiSelect=false,
  maxHeight = '100%',
}: IProps) => {
  const [products, setProducts] = React.useState<DataGridProduct[]>([]);
  const [pageNumber, setPageNumber] = React.useState(0);
  const [totalElements, setTotalElements] = React.useState(10);
  const [filters, setFilters] = React.useState<IFilter[]>([]);

  const fetchProducts = React.useCallback(
    async (currentPage: number, currentFilters: IFilter[]) => {
      const {
        content,
        page,
      }: { content: FlattenedProduct[]; page: IPaginationPageProps } = await getAllProducts2(
        currentPage,
        currentFilters
      );
      setProducts(
        content.map((item) => ({
          ...item,
          id: (item.id ?? item.stockId ?? "").toString(),
        }))
      );
      setTotalElements(page.totalElements);
    },
    []
  );

  React.useEffect(() => {
    fetchProducts(pageNumber, filters);
  }, [fetchProducts, pageNumber, filters]);

  const handleFilterChange = React.useCallback((nextFilters: IFilter[]) => {
    setFilters(nextFilters);
    setPageNumber(0);
  }, []);

  // DataGrid component
  const dataGridComponent = (
    <DataGrid<DataGridProduct>
      data={products}
      rowKeyField="id"
      page={pageNumber}
      maxHeight={typeof maxHeight === 'number' ? `${maxHeight}px` : maxHeight}
      isMultiSelect={isMultiSelect}
      onAddClick={onAddClick}
      setPage={setPageNumber}
      columns={stockTableColumns}
      selectDisabled={selectDisabled}
      selectedItems={selectedItems}
      totalElements={totalElements}
      setSelectedItems={setSelectedItems}
      disabledActions={disabledActions}
      isGroupingEnabled={isGroupingEnabled}
      isColumnSearchEnabled={isColumnSearchEnabled}
      setFilterState={handleFilterChange}
    />
  );

  // If withModal is true, wrap in GenericModal
  if (withModal) {
    return (
      <GenericModal
        size={modalSize || "xl"}
        classes="!bg-black/10"
        title={modalTitle}
        open={modalOpen}
        setOpenModal={setModalOpen}
        disableSaveBtn
      >
        {dataGridComponent}
      </GenericModal>
    );
  }

  // Otherwise, return DataGrid directly
  return dataGridComponent;
};

export default StockTable;