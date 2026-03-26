import React from "react";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import { DataGridReadOnlyProps } from "@/types/hooks/data-grid";
import { IStockItem } from "@/types/hooks/data-grid-read-only";

const DataGridReadOnly: React.FC<DataGridReadOnlyProps> = ({
  onAddClick,
  tableTitle,
  selectedItems,
  isAddDisabled,
  columns = createCols<IStockItem>([["name", "Name"]]),
}) => {
  // this component is only for displaying selected items in read-only mode
  return (
    <DataGrid<IStockItem>
      loading={false}
      rowKeyField="id"
      columns={columns}
      fetchMore={() => {}}
      tableTitle={tableTitle}
      onAddClick={onAddClick}
      data={selectedItems}
      disabledActions={{
        add: isAddDisabled,
      }}
    />
  );
};

export default DataGridReadOnly;
