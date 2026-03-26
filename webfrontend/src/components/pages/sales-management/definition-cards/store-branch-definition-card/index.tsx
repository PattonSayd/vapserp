"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { storeBranchTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import StoreBranchDefinitionCardCreate from "../store-branch-definition-card-create";
import { getAllStoreBranches, PAGE_SIZE } from "@/services/sales-management/definition-cards/store-branch-definition-card";

const StoreBranchDefinitionCard: React.FC = () => {
  // MODAL STATE START
  const [openModal, setOpenModal] = React.useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data, loading, fetchMore,refetch } = useInfiniteFetch<IStockItem>({ fetcher: getAllStoreBranches,pageSize: PAGE_SIZE,});
  // FETCH DATA STATE END
  return (
    <>
        <DataGrid<IStockItem> data={data} rowKeyField="id" loading={loading} fetchMore={fetchMore} maxHeight="calc(100vh - 235px)" columns={storeBranchTableColumns} onAddClick={() => setOpenModal(true)}/>
        <StoreBranchDefinitionCardCreate open={openModal} setOpenModal={setOpenModal} refetchStoreBranch={refetch} />
    </>
  );
};

export default StoreBranchDefinitionCard;