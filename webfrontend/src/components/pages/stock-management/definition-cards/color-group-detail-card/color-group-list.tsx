"use client";
import React from "react";
import { ITableProps } from "ka-table";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import { IStockItem } from "@/types/api/stock-management";
import { IColorGroupListProps } from "@/types/api/stock-management/color-group-definition-card";

const columns: ITableProps<IStockItem>["columns"] = createCols<IStockItem>([
  ["name", "Name"],
]);

const SizeGroupList: React.FC<IColorGroupListProps> = ({
  data,
  loading,
  onAddClick,
  page,
  pageSize,
  totalElements,
  setPage,
  onFilterChange,
}) => {
  return (
    <DataGrid<IStockItem>
      data={data ?? []}
      rowKeyField="id"
      columns={columns}
      loading={loading}
      page={page}
      pageSize={pageSize}
      totalElements={totalElements}
      setPage={setPage}
      onAddClick={onAddClick}
      isColumnSearchEnabled
      setFilterState={onFilterChange}
    />
  );
};

export default SizeGroupList;
