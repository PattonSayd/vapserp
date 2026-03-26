"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import ColorGroupCreateModal from "./color-group-create-modal";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { getAllColorGroupsWithPagination, PAGE_SIZE } from "@/services/stock-management/color-group-definition-card";

const ColorGroupDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [colorGroups, setColorGroups] = React.useState<IStockItem[]>([]);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchColorGroups = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorGroupsWithPagination(page, currentFilters);
        setColorGroups(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchColorGroups(pageNumber, filters);
  }, [fetchColorGroups, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleCreated = React.useCallback(() => {
    setPageNumber(0);
    fetchColorGroups(0, filters);
  }, [fetchColorGroups, filters]);

  return (
    <>
      <DataGrid<IStockItem>
        data={colorGroups}
        rowKeyField="id"
        loading={loading}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        columns={singleColumnTable}
        onAddClick={() => setOpenModal(true)}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />
      <ColorGroupCreateModal
        open={openModal}
        setOpen={setOpenModal}
        onCreated={handleCreated}
      />
    </>
  );
};

export default ColorGroupDefinitionCard;