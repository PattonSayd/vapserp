import React from "react";
import DataGrid from "@/components/common/data-grid";
import { transferEntryWarehouseDocumentTableColumns } from "@/consts/table-columns";
import GenericLookupEditor from "@/components/common/data-grid/generic-lookup-editor";
import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";
import { ContextMenuAction } from "@/types/common/data-grid";

interface IProductTableProps {
  selectedProducts: ISelectedProductForTransferEntry[];
  setSelectedProducts: React.Dispatch<React.SetStateAction<ISelectedProductForTransferEntry[]>>;
  warehouseId: string;
  setCurrentEditingRow: (row: number | null) => void;
  setOpenProductModal: (open: boolean) => void;
  setOpenCellWarehouseModal: (open: boolean) => void;
  setOpenCellUnitModal: (open: boolean) => void;
  setOpenCellProjectModal: (open: boolean) => void;
  setOpenCellResponsibilityModal: (open: boolean) => void;
  onEditProduct?: (product: ISelectedProductForTransferEntry) => void;
}

const ProductsTable: React.FC<IProductTableProps> = ({
  selectedProducts,
  setSelectedProducts,
  warehouseId,
  setCurrentEditingRow,
  setOpenProductModal,
  setOpenCellWarehouseModal,
  setOpenCellUnitModal,
  setOpenCellProjectModal,
  setOpenCellResponsibilityModal,
  onEditProduct,
}) => {
  // ========== DELETE PRODUCT ==========
  const deleteProduct = (rowData: ISelectedProductForTransferEntry) => {
    const updatedProducts = selectedProducts
      .filter((product) => product.lineNumber !== rowData.lineNumber)
      .map((product, index) => ({
        ...product,
        lineNumber: index + 1,
      }));
    
    setSelectedProducts(updatedProducts);
  };

  // ========== CONTEXT MENU ACTIONS ==========
  const actions: ContextMenuAction<ISelectedProductForTransferEntry>[] = [
    ...(onEditProduct
      ? [
          {
            title: "Edit",
            icon: "Edit" as const,
            action: (rowData: ISelectedProductForTransferEntry) => {
              onEditProduct(rowData);
              // Scroll to top
              window.scrollTo({ top: 0, behavior: "smooth" });
            },
          },
        ]
      : []),
    {
      title: "Delete",
      icon: "Trash" as const,
      action: (rowData: ISelectedProductForTransferEntry) => {
        deleteProduct(rowData);
      },
    },
  ];

  return (
    <div>
      <DataGrid<ISelectedProductForTransferEntry>
        rowKeyField="lineNumber"
        data={selectedProducts}
        onAddClick={() => setOpenProductModal(true)}
        columns={transferEntryWarehouseDocumentTableColumns}
        disabledActions={{
          add: !warehouseId,
          search: true,
          filter: true,
          refresh: true,
        }}
        editableColumns={[
          "quantity",
          "unitPrice",
          "amount",
          "warehouseName",
          "stockUnitName",
          "projectName",
          "responsibilityCenterName",
          "comment",
        ]}
        onCellEdit={(rowId, columnKey, newValue) => {
          setSelectedProducts((prev) =>
            prev.map((product) => {
              if (product.lineNumber === rowId) {
                const updatedProduct = { ...product, [columnKey]: newValue };

                // Auto-calculate amount when quantity or unitPrice changes
                if (columnKey === "quantity" || columnKey === "unitPrice") {
                  const quantity = +(updatedProduct.quantity ?? 0) || 0;
                  const unitPrice = +(updatedProduct.unitPrice ?? 0) || 0;
                  updatedProduct.amount = quantity * unitPrice;
                  updatedProduct.subTotal = quantity * unitPrice;
                  updatedProduct.netAmount = quantity * unitPrice;
                } else if (columnKey === "amount") {
                  // If amount is changed directly, recalculate unitPrice
                  const amount = +(updatedProduct.amount ?? 0) || 0;
                  const quantity = +(updatedProduct.quantity ?? 1) || 1;
                  updatedProduct.unitPrice = quantity > 0 ? amount / quantity : 0;
                  updatedProduct.subTotal = amount;
                  updatedProduct.netAmount = amount;
                }

                return updatedProduct;
              }
              return product;
            })
          );
        }}
        cellEditor={{
          content: (props) => {
            switch (props.column.key) {
              case "warehouseName":
                return (
                  <GenericLookupEditor
                    column={props.column}
                    rowKeyValue={props.rowKeyValue}
                    onOpenModal={(rowId: number) => {
                      setCurrentEditingRow(rowId);
                      setOpenCellWarehouseModal(true);
                    }}
                  />
                );
              case "stockUnitName":
                return (
                  <GenericLookupEditor
                    column={props.column}
                    rowKeyValue={props.rowKeyValue}
                    onOpenModal={(rowId: number) => {
                      setCurrentEditingRow(rowId);
                      setOpenCellUnitModal(true);
                    }}
                  />
                );
              case "projectName":
                return (
                  <GenericLookupEditor
                    column={props.column}
                    rowKeyValue={props.rowKeyValue}
                    onOpenModal={(rowId: number) => {
                      setCurrentEditingRow(rowId);
                      setOpenCellProjectModal(true);
                    }}
                  />
                );
              case "name":
                return (
                  <GenericLookupEditor
                    column={props.column}
                    rowKeyValue={props.rowKeyValue}
                    onOpenModal={(rowId: number) => {
                      setCurrentEditingRow(rowId);
                      setOpenCellProjectModal(true);
                    }}
                  />
                );
              case "responsibilityCenterName":
                return (
                  <GenericLookupEditor
                    column={props.column}
                    rowKeyValue={props.rowKeyValue}
                    onOpenModal={(rowId: number) => {
                      setCurrentEditingRow(rowId);
                      setOpenCellResponsibilityModal(true);
                    }}
                  />
                );
              default:
                return null;
            }
          },
        }}
        contextMenuActions={actions}
        selectDisabled={false}
        isMultiSelect={false}
        selectedItems=""
        setSelectedItems={() => {}}
      />
    </div>
  );
};

export default ProductsTable;