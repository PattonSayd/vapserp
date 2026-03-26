"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { serviceTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import ServiceDefinitionCardCreate from "../service-definition-card-create";
import { FlattenedService } from "@/types/api/service-expence-management/definition-cards/service-definition-card";
import { getAllService, PAGE_SIZE } from "@/services/service-expense-management/definition-cards/service-definition-card";

const ServiceDefinitionCard: React.FC = () => {
  // MODAL STATE START
  const [openModal, setOpenModal] = React.useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data, loading, fetchMore, refetch } = useInfiniteFetch<FlattenedService>({fetcher: getAllService,pageSize: PAGE_SIZE, });
  // FETCH DATA STATE END

  return (
    <>
      <DataGrid<FlattenedService>
        data={data}
        rowKeyField="id"
        loading={loading}
        fetchMore={fetchMore}
        maxHeight="calc(100vh - 235px)"
        columns={serviceTableColumns}
        onAddClick={() => setOpenModal(true)}
      />
      <ServiceDefinitionCardCreate open={openModal} setOpenModal={setOpenModal} refetchService={refetch} />
    </>
  );
};
export default ServiceDefinitionCard;
