"use client";
import React, { useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { mainGroupValidationSchema } from "@/validations/stock-management/main-group-definition-card";
import { getAllExpenseMainGroups ,PAGE_SIZE} from "@/services/service-expense-management/definition-cards/expense-definition-card";
import { createNewExpenseMainGroup } from "@/services/service-expense-management/definition-cards/expense-main-group-definition-card";


const ExpenseMainGroupDefinitionCard: React.FC = () => {
  // MODAL STATE START
  const [openModal, setOpenModal] = useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data, loading, fetchMore, refetch } = useInfiniteFetch<IStockItem>({ fetcher: getAllExpenseMainGroups, pageSize: PAGE_SIZE,});
  // FETCH DATA STATE END
  // HANDLE SUBMIT START
  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewExpenseMainGroup(values);
    if (result.success) {
      setOpenModal(false);
      refetch();
    }
  };
  return (
    <>
      <DataGrid<IStockItem>  data={data}  rowKeyField="id"  loading={loading}  fetchMore={fetchMore} columns={singleColumnTable} onAddClick={() => setOpenModal(true)}/>
      <FormModal open={openModal} setOpenModal={setOpenModal} title="Create Expense Main Group" onSubmit={handleSubmit} initialValues={{ name: "" }} validationSchema={mainGroupValidationSchema} >
        {() => (
          <div className="px-6">
            <FormikInput name="name" label="Expense Main Group Name" placeholder="Enter name"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};
export default ExpenseMainGroupDefinitionCard;