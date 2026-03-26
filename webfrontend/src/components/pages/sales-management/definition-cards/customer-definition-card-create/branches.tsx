"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Form, Formik } from "formik";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import React, { useState, useEffect, useMemo } from "react";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { branchesColumns, singleColumnTable } from "@/consts/table-columns";
import { IBranchesProps, ISelectedBranches } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { getAllAreas, getAllRepresentatives } from "@/services/sales-management/definition-cards/customer-definition-card";
import { branchCreateInitialValuesForCustomer, branchCreateValidationSchemaForCustomer } from "@/validations/sales-management/definiton-cards/customer-definition-card";


const Branches = ({ setFieldValue, selectedData, setSelectedData, defaultTin, defaultRepresentativeId, defaultRegionId }: IBranchesProps) => {
  // MODAL STATES
  const [openModal, setOpenModal] = useState(false);
  const [openRegionModal, setOpenRegionModal] = useState(false);
  const [openRepresentativeModal, setOpenRepresentativeModal] = useState(false);
  // FETCH DATA FOR SELECTING FIELDS
  const { data: regionData, loading: regionLoading, fetchMore: regionFetchMore, setFilterState: setRegionFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: 30 });
  const { data: representativeData, loading: representativeLoading, fetchMore: representativeFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllRepresentatives, pageSize: 30 });
  
  React.useEffect(() => {
    setRegionFilters([{ column: "areaType", value: "0", operator: "EQUAL" }]);
  }, [setRegionFilters]);
  useEffect(() => {
    setFieldValue("branches", selectedData);
  }, [selectedData, setFieldValue]);
  const dataWithIndex = selectedData.map((item, index) => ({
    ...item,
    no: index + 1,
  }));

  const initialValues = useMemo(() => ({
    ...branchCreateInitialValuesForCustomer,
    tin: defaultTin || "",
    representativeId: defaultRepresentativeId || "",
    regionId: defaultRegionId || "",
  }), [defaultTin, defaultRepresentativeId, defaultRegionId]);

  // HANDLE ADD BRANCH
  const handleAddBranch = (values: typeof branchCreateInitialValuesForCustomer, { resetForm }: { resetForm: () => void }) => {
    const selectedRepresentative = representativeData.find(r => r.id === values.representativeId);
    const selectedRegion = regionData.find(r => r.id === values.regionId);
    const newBranch: ISelectedBranches = {
      id: Date.now().toString(),
      code: values.code,
      fullName: values.name,
      tin: values.tin,
      representative: {
        id: values.representativeId,
        name: selectedRepresentative?.name || "",
      },
      region: {
        id: values.regionId,
        name: selectedRegion?.name || "",
      },
    };
    setSelectedData([...selectedData, newBranch]);
    resetForm();
    setOpenModal(false);
  };

  return (
    <div>
      <DataGrid<ISelectedBranches> rowKeyField="id" loading={false} maxHeight="300px" data={dataWithIndex} fetchMore={() => {}} selectDisabled={true}  isGroupingEnabled={true} columns={branchesColumns}  onAddClick={() => setOpenModal(true)}/>
      <Formik initialValues={initialValues}  enableReinitialize  validationSchema={branchCreateValidationSchemaForCustomer} onSubmit={handleAddBranch} >
        {({ submitForm, values, errors, touched, setFieldValue: setFormikFieldValue }) => {
          const representativeName = representativeData.find((r) => r.id === values.representativeId)?.name || "";
          const regionName = regionData.find((r) => r.id === values.regionId)?.name || "";
          return (
            <>
              <GenericModal disableSaveBtn={true}   size="md"  classes="!bg-black/10"  title="Add Branch"  open={openModal}  setOpenModal={setOpenModal} onClick={submitForm} >
                <Form>
                  <div className="flex flex-col gap-4 p-4">
                    <FormikInput name="code" label="Code"  placeholder="Enter code"/>
                    <FormikInput name="name" label="Name"  placeholder="Enter name"/>
                    <FormikInput name="tin"  label="Tin"  placeholder="Enter tin"/>
                    <div className={`flex gap-2 ${errors.representativeId && touched.representativeId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly   name="representativeId"   className="!w-full"  label="Representative"  placeholder="Select Representative"   value={representativeName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenRepresentativeModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <div className={`flex gap-2 ${errors.regionId && touched.regionId ? "items-center" : "items-end"}`}>
                      <FormikInput  readonly   name="regionId"   className="!w-full"   label="Region"   placeholder="Select Region"  value={regionName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenRegionModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                  </div>
                </Form>
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"  title="Select Representative"   open={openRepresentativeModal}   setOpenModal={setOpenRepresentativeModal} >
                <DataGrid  disabledActions={{ add: true }}  data={representativeData}  maxHeight="400px"  loading={representativeLoading}  fetchMore={representativeFetchMore}  columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.representativeId}   setSelectedItems={(val) => {  setFormikFieldValue("representativeId", val);  setOpenRepresentativeModal(false); }}  />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"   title="Select Region"   open={openRegionModal}   setOpenModal={setOpenRegionModal} >
                <DataGrid  disabledActions={{ add: true }}   data={regionData}  maxHeight="400px"  loading={regionLoading}   fetchMore={regionFetchMore}   columns={singleColumnTable}   selectDisabled={false}  selectedItems={values.regionId}   setSelectedItems={(val) => { setFormikFieldValue("regionId", val);  setOpenRegionModal(false); }}  />
              </GenericModal>
            </>
          );
        }}
      </Formik>
    </div>
  );
};
export default Branches;