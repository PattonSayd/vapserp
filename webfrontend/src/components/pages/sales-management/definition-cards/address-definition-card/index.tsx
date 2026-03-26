"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { addressTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import AddressDefinitionCardCreate from "../address-definition-card-create";
import { IAddress } from "@/types/api/sales-management/definition-cards/address-definition-card";
import { getAllAddresses, PAGE_SIZE } from "@/services/sales-management/definition-cards/address-definition-card";

const AddressDefinitionCard: React.FC = () => {

  const [openModal, setOpenModal] = React.useState(false);
  const { data, loading, fetchMore,refetch } = useInfiniteFetch<IAddress>({fetcher: getAllAddresses, pageSize: PAGE_SIZE,});
  
  return (
    <>
      <DataGrid<IAddress>
        data={data}
        rowKeyField="id"
        loading={loading}
        fetchMore={fetchMore}
        maxHeight="calc(100vh - 235px)"
        columns={addressTableColumns}
        onAddClick={() => setOpenModal(true)}
      />
        <AddressDefinitionCardCreate open={openModal} setOpenModal={setOpenModal} refetchAddress={refetch} />
    </>
  );
};
export default AddressDefinitionCard;