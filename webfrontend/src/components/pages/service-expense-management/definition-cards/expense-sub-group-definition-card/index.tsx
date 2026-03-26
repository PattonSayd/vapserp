"use client";
import React, { useState, useEffect } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import FormModal from "@/components/common/modal/form-modal";
import { subGroupTableColumns } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { ISubGroupForm } from "@/types/api/stock-management/sub-group-definition-card";
import { subGroupValidationSchema } from "@/validations/stock-management/sub-group-definition-card";
import { getAllExpenseMainGroups, getAllExpenseSubGroups ,PAGE_SIZE} from "@/services/service-expense-management/definition-cards/expense-definition-card";
import { createNewExpenseSubGroup } from "@/services/service-expense-management/definition-cards/expense-sub-group-definition-card";


const ExpenseSubGroupDefinitionCard: React.FC = () => {
  // MODAL STATE START
  const [openModal, setOpenModal] = useState(false);
  const [mainGroups, setMainGroups] = useState<{ id: string; name: string }[]>( []);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data, loading, fetchMore, refetch } = useInfiniteFetch<IStockItem>({fetcher: getAllExpenseSubGroups, pageSize: PAGE_SIZE,});
  // FETCH DATA STATE END
  // HANDLE SUBMIT START
  useEffect(() => {
    getAllExpenseMainGroups().then(setMainGroups);
  }, []);
  const handleSubmit = async (values: ISubGroupForm) => {
    const result = await createNewExpenseSubGroup(values);
    if (result.success) {
      setOpenModal(false);
      refetch();
    }
  };
  return (
    <>
      <DataGrid<IStockItem> data={data}  rowKeyField="id" loading={loading} fetchMore={fetchMore} columns={subGroupTableColumns} onAddClick={() => setOpenModal(true)} />
      <FormModal open={openModal} setOpenModal={setOpenModal} title="Create Expense Sub Group"  onSubmit={handleSubmit}  initialValues={{ name: "", mainGroupId: "" }}  validationSchema={subGroupValidationSchema} >
        {({ values }) => (
          <div className="px-6 py-4 space-y-4">
            <FormikAutocompleteCreate size="xs" valueKey="id" labelKey="name"  name="mainGroupId"  options={mainGroups}  label="Select Expense Main Group" placeholder="Choose main group"  maxHeight="150px"  />
            <FormikInput name="name"  label="Expense Sub Group Name"  placeholder="Enter Expense Sub Group name"  disabled={!values.mainGroupId} />
          </div>
        )}
      </FormModal>
    </>
  );
};
export default ExpenseSubGroupDefinitionCard;