"use client";

import React from "react";
import { useMemo, useCallback } from "react";
import { useModuleTabs } from "@/store/module-tabs";
import DataGrid from "@/components/common/data-grid";
import { createCols } from "@/utils/create-table-col";
import { GetAllUser } from "@/types/api/admin-panel/users";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllUsers, PAGE_SIZE } from "@/services/admin-panel/user-card";

const columns = createCols<GetAllUser & { roleName: string }>([
  ["fullName", "Full Name"], ["roleName", "Role"],
  ["email", "Email"], ["status", "Status"],
]);

const UsersLists = () => {
  const { addTab, setActiveTab } = useModuleTabs((state) => state);
  const { data, loading, fetchMore } = useInfiniteFetch<GetAllUser>({ fetcher: getAllUsers, pageSize: PAGE_SIZE});
  const createTab = useMemo(() => ({icon: "SETTINGS",displayName: "Create User",name: "USER_CREATE_CARD"}), []);
  const handleAddClick = useCallback(() => { addTab(createTab); setActiveTab(createTab)}, [addTab, setActiveTab, createTab]);
  const displayData = useMemo(() =>
      (data || []).map((u) => ({ 
        ...u, roleName: u.role?.name ?? "", status: u.isActive ? "Active" : "InActive",
      })), [data]
  );

  return (
    <DataGrid<GetAllUser>
      data={displayData}
      rowKeyField="id"
      columns={columns}
      loading={loading}
      fetchMore={fetchMore}
      onAddClick={handleAddClick} />
  );
};
export default React.memo(UsersLists);
