import React from "react";
import DataGrid from "@/components/common/data-grid";
import { warehouseTableColumns } from "@/consts/table-columns";
import GenericModal from "@/components/common/modal/generic-modal";
import { CellWarehouseModalProps } from "@/types/api/document/transfer-entry-warehouse-document";


const CellWarehouseModal: React.FC<CellWarehouseModalProps> = ({
  open,
  setOpen,
  warehousesData,
  warehouseLoading,
  fetchMoreWarehouses,
  currentEditingRow,
  setCurrentEditingRow,
  selectedProducts,
  setSelectedProducts,
}) => {
  const handleSelect = (warehouseId: string | string[]) => {
    if (currentEditingRow !== null) {
      const selectedId = Array.isArray(warehouseId) ? warehouseId[0] : warehouseId;
      setSelectedProducts((prev) =>
        prev.map((product) => {
          if (product.lineNumber === currentEditingRow) {
            const selected = warehousesData.find((w) => w.id === selectedId);
            return {
              ...product,
              toWarehouseId: selectedId,
              warehouseName: selected?.name || "",
            };
          }
          return product;
        })
      );
    }
    setOpen(false);
    setCurrentEditingRow(null);
  };

  const handleClose = () => {
    setOpen(false);
    setCurrentEditingRow(null);
  };

  const selectedWarehouseId = selectedProducts.find((p) => p.lineNumber === currentEditingRow)?.toWarehouseId || null

  return (
    <GenericModal size="lg" classes="!bg-black/10" title="Select warehouse for product" open={open} setOpenModal={handleClose} >
      <DataGrid
        maxHeight="400px"
        data={warehousesData}
        selectDisabled={false}
        loading={warehouseLoading}
        disabledActions={{ add: true }}
        fetchMore={fetchMoreWarehouses}
        columns={warehouseTableColumns}
        selectedItems={selectedWarehouseId || ""}
        setSelectedItems={handleSelect}
      />
    </GenericModal>
  );
};

export default CellWarehouseModal;