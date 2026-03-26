import React from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { singleColumnTable } from "@/consts/table-columns";
import GenericModal from "@/components/common/modal/generic-modal";
import { CellProjectModalProps } from "@/types/api/document/transfer-entry-warehouse-document";

const CellProjectModal: React.FC<CellProjectModalProps> = ({
  open,
  setOpen,
  projectsData,
  projectLoading,
  fetchMoreProjects,
  currentEditingRow,
  setCurrentEditingRow,
  selectedProducts,
  setSelectedProducts,
}) => {
  const handleSelect = (projectId: string | string[]) => {
    if (currentEditingRow !== null) {
      const selectedId = Array.isArray(projectId) ? projectId[0] : projectId;
      setSelectedProducts((prev) =>
        prev.map((product) => {
          if (product.lineNumber === currentEditingRow) {
            const selected = projectsData.find((p) => p.id === selectedId);
            return {
              ...product,
              projectId: selectedId,
              projectName: selected?.name || "",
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

  const selectedProjectId = selectedProducts.find((p) => p.lineNumber === currentEditingRow)?.projectId || null;

  return (
    <GenericModal size="lg" classes="!bg-black/10" title="Select project for product" open={open} setOpenModal={handleClose} >
      <DataGrid<IStockItem>
        maxHeight="400px"
        data={projectsData}
        selectDisabled={false}
        loading={projectLoading}
        disabledActions={{ add: true }}
        fetchMore={fetchMoreProjects}
        columns={singleColumnTable}
        selectedItems={selectedProjectId || ""}
        setSelectedItems={handleSelect}
      />
    </GenericModal>
  );
};

export default CellProjectModal;
