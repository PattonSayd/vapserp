"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { barcodeTableColumns } from "@/consts/table-columns";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import BarcodeDefinitionCardCreate from "../barcode-definition-card-create";
import { getAllBarcodesWithPagination,PAGE_SIZE,} from "@/services/stock-management/barcode-definition-card";

const BarcodeDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [barcodes, setBarcodes] = React.useState<IStockItem[]>([]);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchBarcodes = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllBarcodesWithPagination(
          page,
          currentFilters
        );
        setBarcodes(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchBarcodes(pageNumber, filters);
  }, [fetchBarcodes, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleRefetch = React.useCallback(() => {
    fetchBarcodes(pageNumber, filters);
  }, [fetchBarcodes, pageNumber, filters]);

  return (
    <>
      <DataGrid<IStockItem>
        data={barcodes}
        rowKeyField="id"
        loading={loading}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        columns={barcodeTableColumns}
        onAddClick={() => setOpenModal(true)}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
        maxHeight = '100%'
      />

      <BarcodeDefinitionCardCreate
        open={openModal}
        setOpenModal={setOpenModal}
        refetchBarcode={handleRefetch}
      />
    </>
  );
};

export default BarcodeDefinitionCard;
