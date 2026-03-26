"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Formik, Form } from "formik";
import React, { useState } from "react";
import MainGroupWatcher from "./main-group-watcher";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import FormikInput from "@/components/ui/formik/formik-input";
import { getAllTaxes } from "@/services/stock-management/tax";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllUnits } from "@/services/stock-management/unit-definition-card";
import { singleColumnTable, unitTableColumns, taxTableColumns, subGroupTableColumns } from "@/consts/table-columns";
import { getAllServiceMainGroups } from "@/services/service-expense-management/definition-cards/service-main-group-definition-card";
import { serviceInitialValues, serviceValidationSchema } from "@/validations/service-expense-management/definition-cards/service-definition-card";
import { IServiceCreateValues, IServiceDefinitionCardCreateProps } from "@/types/api/service-expence-management/definition-cards/service-definition-card";
import { createNewService,  getAllAccountingCodes,  getAllServiceSubGroups, PAGE_SIZE } from "@/services/service-expense-management/definition-cards/service-definition-card";


const ServiceDefinitionCardCreate: React.FC<IServiceDefinitionCardCreateProps> = ({ open, setOpenModal, refetchService }) => {

  // MODAL STATE START
  const [openMainGroupModal, setOpenMainGroupModal] = useState(false);
  const [openSubGroupModal, setOpenSubGroupModal] = useState(false);
  const [openUnitModal, setOpenUnitModal] = useState(false);
  const [openTaxModal, setOpenTaxModal] = useState(false);
  const [openAccountingCodeModal, setOpenAccountingCodeModal] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data: mainGroupsData, loading: mainGroupLoading, fetchMore: fetchMoreMainGroups } = useInfiniteFetch<IStockItem>({  fetcher: getAllServiceMainGroups,  pageSize: PAGE_SIZE });
  const { data: subGroupsData, loading: subGroupLoading, fetchMore: fetchMoreSubGroups, setFilterState: setSubGroupFilters } = useInfiniteFetch<IStockItem>({  fetcher: getAllServiceSubGroups,  pageSize: PAGE_SIZE });
  const { data: unitsData, loading: unitLoading, fetchMore: fetchMoreUnits } = useInfiniteFetch<IStockItem>({  fetcher: getAllUnits,  pageSize: PAGE_SIZE });
  const { data: taxesData, loading: taxLoading, fetchMore: fetchMoreTaxes } = useInfiniteFetch<IStockItem>({  fetcher: getAllTaxes,  pageSize: PAGE_SIZE });
  const { data: accountingCodesData, loading: accountingCodeLoading, fetchMore: fetchMoreAccountingCodes } = useInfiniteFetch<IStockItem>({  fetcher: getAllAccountingCodes, pageSize: PAGE_SIZE });
  // FETCH DATA STATE END
  // HANDLE SUBMIT START
  const handleSubmit = async (values: IServiceCreateValues, { resetForm }: { resetForm: () => void }) => {
    if (isSubmitting) return; 
    setIsSubmitting(true);
    try {
      const result = await createNewService(values);
      if (result.success) {
        resetForm();
        setOpenModal(false);
        refetchService();
      }
    } finally {
      setIsSubmitting(false);
    }
  };
  return (
    <Formik  onSubmit={handleSubmit} initialValues={serviceInitialValues}  validationSchema={serviceValidationSchema} enableReinitialize >
      {({ setFieldValue, values, errors, touched, submitForm }) => {
        
        const mainGroupName = mainGroupsData.find((m) => m.id === values.mainGroupId)?.name || "";
        const subGroupName = subGroupsData.find((s) => s.id === values.subGroupId)?.name || "";
        const selectedUnit = unitsData.find((u) => u.id === values.unitId);
        const unitName = selectedUnit?.code || "";
        const taxName = taxesData.find((t) => t.id === values.taxId)?.name || "";
        const accountingCodeName = accountingCodesData.find((a) => a.id === values.accountId)?.name || "";

        return (
          <Form>
             <MainGroupWatcher setSubGroupFilters={setSubGroupFilters} />
            <GenericModal  disableSaveBtn={true}  size="md"  classes="!bg-black/10" title="Create Service"   open={open}   setOpenModal={setOpenModal}  onClick={() => !isSubmitting && submitForm()} >
              <div className="grid grid-cols-1 gap-3 p-4">
                <FormikInput name="code" label="Code" placeholder="Code" disabled={isSubmitting} />
                <FormikInput name="name" label="Name" placeholder="Name" disabled={isSubmitting} />
                <FormikInput name="foreignName" label="Foreign Name" placeholder="Foreign Name" disabled={isSubmitting} />
                <FormikInput name="taxCode" label="Tax Code" placeholder="Tax Code" disabled={isSubmitting} />
                <div className={`flex gap-2 ${errors.mainGroupId && touched.mainGroupId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="mainGroupId" className="!w-full" label="Main Group" placeholder="Select Main Group" value={mainGroupName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenMainGroupModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                  <div className={`flex gap-2 ${errors.subGroupId && touched.subGroupId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="subGroupId" className="!w-full" label="Sub Group" placeholder="Sub Group" value={subGroupName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => values.mainGroupId && setOpenSubGroupModal(true)}
                          className={!values.mainGroupId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                          size={14}
                        />
                      }/>
                    </div>
                <div className={`flex gap-2 ${errors.unitId && touched.unitId ? "items-center" : "items-end"}`}>
                  <FormikInput  readonly   name="unitId"  className="!w-full" label="Unit"  placeholder="Unit"  value={unitName} disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenUnitModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.taxId && touched.taxId ? "items-center" : "items-end"}`}>
                  <FormikInput   readonly  name="taxId"  className="!w-full"   label="Tax"  placeholder="Tax"   value={taxName}  disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenTaxModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.accountId && touched.accountId ? "items-center" : "items-end"}`}>
                  <FormikInput  readonly  name="accountId"  className="!w-full"   label="Accounting Code"  placeholder="Accounting code"  value={accountingCodeName} disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenAccountingCodeModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
              </div>
              <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"  title="Select Main Group"   open={openMainGroupModal}   setOpenModal={setOpenMainGroupModal} >
                <DataGrid  disabledActions={{ add: true }} data={mainGroupsData}   maxHeight="400px"  loading={mainGroupLoading}  fetchMore={fetchMoreMainGroups}   columns={singleColumnTable}  selectDisabled={false}   selectedItems={values.mainGroupId} 
                  setSelectedItems={(val) => {
                    const selectedId = (Array.isArray(val) ? val[0] : val) || "";
                    setFieldValue("mainGroupId", selectedId);
                    if (selectedId !== values.mainGroupId) {
                      setFieldValue("subGroupId", "");
                    }
                    if (selectedId) {
                      setSubGroupFilters([{ column: "mainGroupId", value: selectedId as string, operator: "EQUAL" }]);
                    }
                    setOpenMainGroupModal(false);
                  }} 
                />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"  title="Select Sub Group"   open={openSubGroupModal}  setOpenModal={setOpenSubGroupModal} >
                <DataGrid  disabledActions={{ add: true }} data={subGroupsData}   maxHeight="400px"   loading={subGroupLoading}   fetchMore={fetchMoreSubGroups}   columns={subGroupTableColumns}   selectDisabled={false}   selectedItems={values.subGroupId}  setSelectedItems={(val) => {  setFieldValue("subGroupId", val);  setOpenSubGroupModal(false);}} />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"   title="Select Unit"   open={openUnitModal}   setOpenModal={setOpenUnitModal} >
                <DataGrid   disabledActions={{ add: true }}  data={unitsData}   maxHeight="400px"   loading={unitLoading}  fetchMore={fetchMoreUnits}   columns={unitTableColumns}   selectDisabled={false}   selectedItems={values.unitId}   setSelectedItems={(val) => {  setFieldValue("unitId", val); setOpenUnitModal(false);}}  />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg" classes="!bg-black/10"  title="Select Tax" open={openTaxModal} setOpenModal={setOpenTaxModal} >
                <DataGrid  disabledActions={{ add: true }} data={taxesData}  maxHeight="400px"   loading={taxLoading}  fetchMore={fetchMoreTaxes}   columns={taxTableColumns}  selectDisabled={false}   selectedItems={values.taxId}   setSelectedItems={(val) => { setFieldValue("taxId", val);  setOpenTaxModal(false);  }} />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"  title="Select Accounting Code"  open={openAccountingCodeModal}  setOpenModal={setOpenAccountingCodeModal} >
                <DataGrid disabledActions={{ add: true }}  data={accountingCodesData}   maxHeight="400px"  loading={accountingCodeLoading}  fetchMore={fetchMoreAccountingCodes}   columns={singleColumnTable}  selectDisabled={false}   selectedItems={values.accountId}   setSelectedItems={(val) => { setFieldValue("accountId", val);  setOpenAccountingCodeModal(false);   }}  />
              </GenericModal>
            </GenericModal>
          </Form>
        );
      }}
    </Formik>
  );
};
export default ServiceDefinitionCardCreate;