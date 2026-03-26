"use client";
import React from "react";
import { useModuleTabs } from "@/store/module-tabs";
import DataGrid from "@/components/common/data-grid";
import { customerTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { FlattenedCustomer } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { getAllCustomer, PAGE_SIZE } from "@/services/sales-management/definition-cards/customer-definition-card";


const CustomerDefinitionCard: React.FC = () => {
  const { data, loading, fetchMore } = useInfiniteFetch<FlattenedCustomer>({ fetcher: getAllCustomer, pageSize: PAGE_SIZE, });
  const { addTab, setActiveTab } = useModuleTabs((state) => state);
 
 
  const create_tab = {
    id:"CUSTOMER_DEFINITION_CARD",
    icon: "DEFINITION_CARDS",
    displayName: "Create Customer",
    name: "CUSTOMER_DEFINITION_CARD_CREATE",
  };

  return (
    <DataGrid<FlattenedCustomer>
      data={data}
      rowKeyField="id"
      columns={customerTableColumns}
      loading={loading}
      fetchMore={fetchMore}
      onAddClick={() => {
        addTab(create_tab);
        setActiveTab(create_tab);
      }}
    />
  );
};

export default CustomerDefinitionCard;