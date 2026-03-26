"use client";
import React, { useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { responsibilityCenterValidationSchema } from "@/validations/sales-management/definiton-cards/responsibility-center-definition-card";
import { createNewResponsibilityCenter, getAllResponsibilityCenter ,PAGE_SIZE, } from "@/services/stock-management/responsibility-center-definition-card";

const ResponsibilityCenterDefinitionCard: React.FC = () => {
  // MODAL STATE START
  const [openModal, setOpenModal] = useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data, loading, fetchMore, refetch } = useInfiniteFetch<IStockItem>({fetcher: getAllResponsibilityCenter,pageSize: PAGE_SIZE, });
  // FETCH DATA STATE END
  // HANDLE SUBMIT START
  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewResponsibilityCenter(values);
    if (result.success) {
      setOpenModal(false);
      refetch();
    }
  };
  return (
    <>
      <DataGrid<IStockItem> data={data} rowKeyField="id" loading={loading} fetchMore={fetchMore} columns={singleColumnTable}  onAddClick={() => setOpenModal(true)}/>
      <FormModal open={openModal} setOpenModal={setOpenModal} title="Create Responsibility Center" onSubmit={handleSubmit} initialValues={{ name: "" }} validationSchema={responsibilityCenterValidationSchema}>
        {() => (
          <div className="px-6">
            <FormikInput name="name" label="Responsibility Center Name" placeholder="Enter responsibility center name"/>
          </div>
        )}
      </FormModal>
    </>
  );
};

export default ResponsibilityCenterDefinitionCard;