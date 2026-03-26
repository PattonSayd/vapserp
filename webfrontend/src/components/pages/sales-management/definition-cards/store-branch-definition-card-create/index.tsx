"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Formik, Form } from "formik";
import React, { useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { singleColumnTable, customerTableColumns } from "@/consts/table-columns";
import { FlattenedCustomer } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { createNewStoreBranch, PAGE_SIZE } from "@/services/sales-management/definition-cards/store-branch-definition-card";
import { getAllAreas, getAllCustomer, getAllRepresentatives } from "@/services/sales-management/definition-cards/customer-definition-card";
import { storeBranchInitialValues, storeBranchValidationSchema } from "@/validations/sales-management/definiton-cards/store-branch-definition-card";
import IStoreBranchreateValues, { IStoreBranchDefinitionCardCreateProps } from "@/types/api/sales-management/definition-cards/store-branch-definition-card-create";


const StoreBranchDefinitionCardCreate: React.FC<IStoreBranchDefinitionCardCreateProps> = ({ open, setOpenModal, refetchStoreBranch }) => {

  // MODAL STATE START
  const [openRepresentativeModal, setOpenRepresentativeModal] = useState(false);
  const [openRegionModal, setOpenRegionModal] = useState(false);
  const [openCustomerModal, setOpenCustomerModal] = useState(false)
  const [isSubmitting, setIsSubmitting] = useState(false);
  // MODAL STATE END
  // FETCH DATA STATE START
  const { data: representativesData, loading: representativeLoading, fetchMore: fetchMoreRepresentatives } = useInfiniteFetch<IStockItem>({ fetcher: getAllRepresentatives, pageSize: PAGE_SIZE });
  const { data: regionsData, loading: regionsLoading, fetchMore: fetchMoreRegions, setFilterState: setRegionFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: PAGE_SIZE });
  const { data: customersData, loading: customersLoading, fetchMore: fetchMoreCustomers } = useInfiniteFetch<FlattenedCustomer>({ fetcher: getAllCustomer,  pageSize: PAGE_SIZE });
  // FETCH DATA STATE END
  // HANDLE SUBMIT START
  React.useEffect(() => {
    setRegionFilters([{ column: "areaType", value: "3", operator: "EQUAL" }]);
  }, [setRegionFilters]);
  const handleSubmit = async (values: IStoreBranchreateValues, { resetForm }: { resetForm: () => void }) => {
    if (isSubmitting) return; 
    setIsSubmitting(true);
    try {
      const result = await createNewStoreBranch(values);
      if (result.success) {
        resetForm();
        setOpenModal(false);
        refetchStoreBranch();
      }
    } finally {
      setIsSubmitting(false);
    }
  };
  return (
    <Formik onSubmit={handleSubmit} initialValues={storeBranchInitialValues} validationSchema={storeBranchValidationSchema} enableReinitialize >
      {({ setFieldValue, values, errors, touched, submitForm }) => {
        const representativeName = representativesData.find((r) => r.id === values.representativeId)?.name || "";
        const regionName = regionsData.find((r) => r.id === values.regionId)?.name || "";
        const customerName = customersData.find((c) => c.id === values.customerId)?.name || "";
        return (
          <Form>
            <GenericModal  disableSaveBtn={true}  size="md"  classes="!bg-black/10"title="Create Store Branch" open={open} setOpenModal={setOpenModal}  onClick={() => !isSubmitting && submitForm()}>
              <div className="grid grid-cols-1 gap-3 p-4">
                <FormikInput name="code" label="Code" placeholder="Enter code" disabled={isSubmitting} />
                <FormikInput name="name" label="Name" placeholder="Enter name" disabled={isSubmitting} />
                <FormikInput name="tin" label="TIN" placeholder="Enter TIN" disabled={isSubmitting} />
                <div className={`flex gap-2 ${errors.representativeId && touched.representativeId ? "items-center" : "items-end"}`}>
                  <FormikInput  readonly name="representativeId"  className="!w-full"  label="Representative"  placeholder="Select representative"  value={representativeName} disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenRepresentativeModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.regionId && touched.regionId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="regionId" className="!w-full" label="Region" placeholder="Select region" value={regionName} disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenRegionModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.customerId && touched.customerId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly  name="customerId" className="!w-full"  label="Customer"  placeholder="Select customer"  value={customerName}  disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenCustomerModal(true)}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>
              </div>
              <GenericModal disableSaveBtn size="lg" classes="!bg-black/10"  title="Select Representative"  open={openRepresentativeModal}  setOpenModal={setOpenRepresentativeModal} >
                <DataGrid   disabledActions={{ add: true }}  data={representativesData}   maxHeight="400px"  loading={representativeLoading}   fetchMore={fetchMoreRepresentatives}   columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.representativeId}   setSelectedItems={(val) => {  setFieldValue("representativeId", val);  setOpenRepresentativeModal(false);  }} 
                />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"  title="Select Region" open={openRegionModal} setOpenModal={setOpenRegionModal} >
                <DataGrid  disabledActions={{ add: true }}  data={regionsData}   maxHeight="400px"  loading={regionsLoading}  fetchMore={fetchMoreRegions}  columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.regionId}  setSelectedItems={(val) => { setFieldValue("regionId", val);  setOpenRegionModal(false); }}   />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"   title="Select Customer"   open={openCustomerModal}  setOpenModal={setOpenCustomerModal} >
                <DataGrid<FlattenedCustomer> disabledActions={{ add: true }} data={customersData}  maxHeight="400px"  loading={customersLoading}  fetchMore={fetchMoreCustomers}   columns={customerTableColumns}   selectDisabled={false}   selectedItems={values.customerId}   setSelectedItems={(val) => {  setFieldValue("customerId", val);  setOpenCustomerModal(false); }}   />
              </GenericModal>
            </GenericModal>
          </Form>
        );
      }}
    </Formik>
  );
};
export default StoreBranchDefinitionCardCreate;