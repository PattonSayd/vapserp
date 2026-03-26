"use client";
import { ITableProps } from "ka-table";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import SizeGroupCreateModal from "./size-group-create-modal";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { getAllSizeGroupsWithPagination, PAGE_SIZE } from "@/services/stock-management/size-group-definition-card";

const columns: ITableProps<IStockItem>["columns"] = createCols<IStockItem>([
  ["name", "Name"],
]);

const SizeGroupDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [sizeGroups, setSizeGroups] = React.useState<IStockItem[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchSizeGroups = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizeGroupsWithPagination(page, currentFilters);
        setSizeGroups(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchSizeGroups(pageNumber, filters);
  }, [fetchSizeGroups, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  return (
    <>
      <DataGrid<IStockItem>
        data={sizeGroups}
        rowKeyField="id"
        columns={columns}
        loading={loading}
        onAddClick={() => setOpenModal(true)}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />

      <SizeGroupCreateModal
        open={openModal}
        setOpen={setOpenModal}
        onCreated={() => {
          setPageNumber(0);
          fetchSizeGroups(0, filters);
        }}
      />
    </>
  );
};

export default SizeGroupDefinitionCard;