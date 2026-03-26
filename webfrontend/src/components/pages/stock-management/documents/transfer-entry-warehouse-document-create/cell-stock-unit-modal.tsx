import React from "react";
import DataGrid from "@/components/common/data-grid";
import GenericModal from "@/components/common/modal/generic-modal";
import { IStockUnit} from "@/types/api/stock-management/unit-definition-card";
import { CellUnitModalProps } from "@/types/api/document/transfer-entry-warehouse-document";


const CellUnitModal: React.FC<CellUnitModalProps> = ({
  open,
  setOpen,
  unitData,
  currentEditingRow,
  setCurrentEditingRow,
  selectedProducts,
  setSelectedProducts,
}) => {
  const handleSelect = (unitId: string | string[]) => {
    if (currentEditingRow !== null) {
      const selectedId = Array.isArray(unitId) ? unitId[0] : unitId;
       setSelectedProducts((prev) =>
        prev.map((product) => {
          if (product.lineNumber === currentEditingRow) {
            const selected: IStockUnit | undefined = unitData.find((u) => u.id === selectedId);
            return {
              ...product,
              stockUnitId: selectedId,
              stockUnitName: selected?.unitCode || "",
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

  const selectedUnitId =
    currentEditingRow !== null
      ? selectedProducts.find((p) => p.lineNumber === currentEditingRow)?.stockUnitId || null
      : null;

  return (
    <GenericModal
      size="lg"
      classes="!bg-black/10"
      title="Select unit for product"
      open={open}
      setOpenModal={handleClose}
    >
      <DataGrid
        maxHeight="400px"
        data={unitData}
        rowKeyField="id"
        selectDisabled={false}
        disabledActions={{ add: true }}
        setSelectedItems={handleSelect}
        selectedItems={selectedUnitId || ""}
        columns={[{ key: "unitCode", title: "Unit Name" }]}
      />
    </GenericModal>
  );
};

export default CellUnitModal;