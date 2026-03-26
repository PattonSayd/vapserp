"use client";
import React from "react";
import { ITableProps } from "ka-table";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import { IStockItem } from "@/types/api/stock-management";
import { ISizeGroupListProps } from "@/types/api/stock-management/size-group-definition-card";

const columns: ITableProps<IStockItem>["columns"] = createCols<IStockItem>([
  ["name", "Name"],
]);

const SizeGroupList: React.FC<ISizeGroupListProps> = ({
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
      onAddClick={onAddClick}
      page={page}
      pageSize={pageSize}
      totalElements={totalElements}
      setPage={setPage}
      isColumnSearchEnabled
      setFilterState={onFilterChange}
    />
  );
};

export default SizeGroupList;
