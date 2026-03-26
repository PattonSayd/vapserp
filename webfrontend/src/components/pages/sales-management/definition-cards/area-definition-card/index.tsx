"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { areaTableColumns } from "@/consts/table-columns";
import AreaDefinitionCardCreate from "../area-definition-card-create";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { PAGE_SIZE } from "@/services/sales-management/definition-cards/area-definition-card";
import { getAllAreas } from "@/services/sales-management/definition-cards/customer-definition-card";


const AreaDefinitionCard: React.FC = () => {

  const [openModal, setOpenModal] = React.useState(false);
  const { data, loading, fetchMore,refetch } = useInfiniteFetch<IStockItem>({fetcher: getAllAreas, pageSize: PAGE_SIZE,});
  
  return (
    <>
      <DataGrid<IStockItem>
        data={data}
        rowKeyField="id"
        loading={loading}
        fetchMore={fetchMore}
        maxHeight="calc(100vh - 235px)"
        columns={areaTableColumns}
        onAddClick={() => setOpenModal(true)}
      />
        <AreaDefinitionCardCreate open={openModal} setOpenModal={setOpenModal} refetchArea={refetch} />
    </>
  );
};
export default AreaDefinitionCard;