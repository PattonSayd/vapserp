"use client";

import { ITableProps } from "ka-table";
import React, { useCallback, useMemo } from "react";
import { useModuleTabs } from "@/store/module-tabs";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import { RoleList } from "@/types/api/admin-panel/roles";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllRoles, PAGE_SIZE } from "@/services/admin-panel/role-card";

const columns: ITableProps<RoleList>["columns"] = createCols<RoleList>([["name", "Role"]]);
const RolesLists = () => {
  const { addTab, setActiveTab } = useModuleTabs((state) => state);
  const { data, loading, fetchMore } = useInfiniteFetch<RoleList>({ fetcher: getAllRoles, pageSize: PAGE_SIZE });
  const createTab = useMemo(() => ({ icon: "SETTINGS", displayName: "Create Role", name: "CREATE_ROLE_CARD" }), []);
  const handleAddClick = useCallback(() => {addTab(createTab); setActiveTab(createTab)}, [addTab, setActiveTab, createTab]);

  return (
    <DataGrid<RoleList>
      data={data}
      rowKeyField="id"
      columns={columns}
      loading={loading}
      fetchMore={fetchMore}      
      onAddClick={handleAddClick} />
  );
};

export default React.memo(RolesLists);
