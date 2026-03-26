import React from "react";
import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import GenericModal from "@/components/common/modal/generic-modal";
import { CellResponsibilityCenterModalProps } from "@/types/api/document/transfer-entry-warehouse-document";



const CellResponsibilityCenterModal: React.FC<CellResponsibilityCenterModalProps> = ({
  open,
  setOpen,
  responsibilityCentersData,
  responsibilityCenterLoading,
  fetchMoreResponsibilityCenters,
  currentEditingRow,
  setCurrentEditingRow,
  selectedProducts,
  setSelectedProducts,
}) => {
  const handleSelect = (responsibilityId: string | string[]) => {
    if (currentEditingRow !== null) {
      const selectedId = Array.isArray(responsibilityId) ? responsibilityId[0] : responsibilityId;
      setSelectedProducts((prev) =>
        prev.map((product) => {
          if (product.lineNumber === currentEditingRow) {
            const selected = responsibilityCentersData.find((r) => r.id === selectedId);
            return {
              ...product,
              responsibilityCenterId: selectedId,
              responsibilityCenterName: selected?.name || "",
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

  const selectedResponsibilityCenterId = selectedProducts.find((p) => p.lineNumber === currentEditingRow)?.responsibilityCenterId || null;

  return (
    <GenericModal size="lg" open={open} classes="!bg-black/10" setOpenModal={handleClose} title="Select responsibility center for product">
      <DataGrid
        maxHeight="400px"
        data={responsibilityCentersData}
        selectDisabled={false}
        loading={responsibilityCenterLoading}
        disabledActions={{ add: true }}
        fetchMore={fetchMoreResponsibilityCenters}
        columns={singleColumnTable}
        selectedItems={selectedResponsibilityCenterId || ""}
        setSelectedItems={handleSelect}
      />
    </GenericModal>
  );
};

export default CellResponsibilityCenterModal;