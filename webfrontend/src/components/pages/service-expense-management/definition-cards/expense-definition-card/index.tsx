"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import { expenseTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllExpense, PAGE_SIZE } from "@/services/service-expense-management/definition-cards/expense-definition-card";
import { FlattenedExpense } from "@/types/api/service-expence-management/definition-cards/expense-definition-card";
import ExpenseDefinitionCardCreate from "../expense-definition-card-create";
const ExpenseDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const { data, loading, fetchMore, refetch } = useInfiniteFetch<FlattenedExpense>({fetcher: getAllExpense, pageSize: PAGE_SIZE,
  });
  return (
    <>
      <DataGrid<FlattenedExpense>
        data={data}
        rowKeyField="id"
        loading={loading}
        fetchMore={fetchMore}
        maxHeight="calc(100vh - 235px)"
        columns={expenseTableColumns}
        onAddClick={() => setOpenModal(true)}
      />
      <ExpenseDefinitionCardCreate open={openModal} setOpenModal={setOpenModal} refetchExpense={refetch} />
    </>
  );
};
export default ExpenseDefinitionCard;