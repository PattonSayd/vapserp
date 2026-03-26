"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Formik, Form } from "formik";
import React, { useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { singleColumnTable, customerTableColumns, storeBranchTableColumns } from "@/consts/table-columns";
import { FlattenedCustomer } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { getAllAreas, getAllCustomer } from "@/services/sales-management/definition-cards/customer-definition-card";
import { addressInitialValues, addressValidationSchema } from "@/validations/sales-management/definiton-cards/address-definition-card";
import { createNewAddress, getAllStoreBranches, PAGE_SIZE } from "@/services/sales-management/definition-cards/address-definition-card";
import { IAddressCreateValues, IAddressDefinitionCardCreateProps } from "@/types/api/sales-management/definition-cards/address-definition-card";


const AddressDefinitionCardCreate: React.FC<IAddressDefinitionCardCreateProps> = ({ open, setOpenModal, refetchAddress }) => {
//  MODAL STATES
  const [openCustomerModal, setOpenCustomerModal] = useState(false);
  const [openBranchModal, setOpenBranchModal] = useState(false);
  const [openCountryModal, setOpenCountryModal] = useState(false);
  const [openCityModal, setOpenCityModal] = useState(false);
  const [openDistrictModal, setOpenDistrictModal] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
//  FETCHING DATA FOR SELECTING FIELDS
  const { data: customersData, loading: customersLoading, fetchMore: fetchMoreCustomers } = useInfiniteFetch<FlattenedCustomer>({ fetcher: getAllCustomer,  pageSize: PAGE_SIZE });
  const { data: branchesData, loading: branchesLoading, fetchMore: fetchMoreBranches, setFilterState: setBranchFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllStoreBranches,  pageSize: PAGE_SIZE });
  const { data: countryData, loading: countryLoading, fetchMore: fetchMoreCountry, setFilterState: setCountryFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas,  pageSize: PAGE_SIZE });
  const { data: cityData, loading: cityLoading, fetchMore: fetchMoreCity, setFilterState: setCityFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: PAGE_SIZE });
  const { data: districtData, loading: districtLoading, fetchMore: fetchMoreDistrict, setFilterState: setDistrictFilters } = useInfiniteFetch<IStockItem>({  fetcher: getAllAreas,  pageSize: PAGE_SIZE });
//  SET DEFAULT COUNTRY FILTER
  React.useEffect(() => {
    setCountryFilters([{ column: "areaType", value: "1", operator: "EQUAL" }]);
  }, [setCountryFilters]);
//  FORM SUBMISSION HANDLER
  const handleSubmit = async (values: IAddressCreateValues, { resetForm }: { resetForm: () => void }) => {
    if (isSubmitting) return; 
    setIsSubmitting(true);
    try {
      const result = await createNewAddress(values);
      if (result.success) {
        resetForm();
        setOpenModal(false);
        refetchAddress();
      }
    } finally {
      setIsSubmitting(false);
    }
  };
  return (
    <Formik initialValues={addressInitialValues} validationSchema={addressValidationSchema} onSubmit={handleSubmit} enableReinitialize
    >

      {({ submitForm, values, errors, touched, setFieldValue }) => {
        const customerName = customersData.find((c) => c.id === values.customerId)?.name || "";
        const branchName = branchesData.find((b) => b.id === values.storeBranchId)?.name || "";
        const countryName = countryData.find((c) => c.id === values.countryId)?.name || "";
        const cityName = cityData.find((c) => c.id === values.cityId)?.name || "";
        const districtName = districtData.find((d) => d.id === values.districtId)?.name || "";
        const isBranchDisabled = !values.customerId || isSubmitting;
        const isCityDisabled = !values.countryId || isSubmitting;
        const isDistrictDisabled = !values.cityId || isSubmitting;
       
        return (
          <Form>
            {/* -- MODAL FOR CREATING ADDRESS -- */}
            <GenericModal  disableSaveBtn={true}  size="lg"  title="Create Address"   open={open}   setOpenModal={setOpenModal} onClick={() => !isSubmitting && submitForm()}>
              <div className="grid grid-cols-2 gap-4 p-4">
                { /*-- FORM FIELDS --*/ }
                <div className={`col-span-2 flex gap-2 ${errors.customerId && touched.customerId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="customerId" className="!w-full" label="Customer" placeholder="Select Customer" value={customerName} disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenCustomerModal(true)}
                      size={14}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                    />
                  }/>
                </div>
                <div className={`col-span-2 flex gap-2 ${errors.storeBranchId && touched.storeBranchId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="storeBranchId" className="!w-full" label="Branch" placeholder={!values.customerId ? "Select customer first" : "Select Branch (Optional)"} value={branchName} disabled={isBranchDisabled} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isBranchDisabled && setOpenBranchModal(true)}
                      size={14}
                      className={isBranchDisabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                    />
                  }/>
                </div>
                 <div className="col-span-2">
                  <FormikInput name="address" label="Address" placeholder="Enter address (max 50 characters)"  disabled={isSubmitting}/>
                </div>
                <div className={`flex gap-2 ${errors.countryId && touched.countryId ? "items-center" : "items-end"}`}>
                  <FormikInput  readonly   name="countryId"  className="!w-full"  label="Country"   placeholder="Select Country"   value={countryName}  disabled={isSubmitting} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isSubmitting && setOpenCountryModal(true)}
                      size={14}
                      className={isSubmitting ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.cityId && touched.cityId ? "items-center" : "items-end"}`}>
                  <FormikInput  readonly  name="cityId"   className="!w-full"  label="City"  placeholder={!values.countryId ? "Select country first" : "Select City"} value={cityName}  disabled={isCityDisabled} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isCityDisabled && setOpenCityModal(true)}
                      size={14}
                      className={isCityDisabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                    />
                  }/>
                </div>
                <div className={`flex gap-2 ${errors.districtId && touched.districtId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="districtId"  className="!w-full"  label="District"  placeholder={!values.cityId ? "Select city first" : "Select District (Optional)"}  value={districtName}  disabled={isDistrictDisabled} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => !isDistrictDisabled && setOpenDistrictModal(true)}
                      size={14}
                      className={isDistrictDisabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                    />
                  }/>
                </div>   
                <FormikInput name="street"  label="Street"  placeholder="Enter street (max 100 characters)"  disabled={isSubmitting}/>             
                <FormikInput name="buildingNumber"  label="Building Number"  placeholder="Enter building number (max 20 characters)"  disabled={isSubmitting} />          
                <FormikInput  name="postalCode"  label="Postal Code"  placeholder="Enter postal code (max 10 characters)"  disabled={isSubmitting} />           
                <FormikInput  name="latitude" type="number"  label="Latitude"  placeholder="Enter latitude (max 50 characters)"  disabled={isSubmitting} />           
                <FormikInput  name="longitude" type="number"  label="Longitude"  placeholder="Enter longitude (max 50 characters)"  disabled={isSubmitting}  />
              </div>
            </GenericModal>
            {/* -- MODALS FOR SELECTING RELATED ENTITIES -- */}
            <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"  title="Select Customer"   open={openCustomerModal}   setOpenModal={setOpenCustomerModal}>
              <DataGrid  disabledActions={{ add: true }}  data={customersData}   maxHeight="400px"  loading={customersLoading}   fetchMore={fetchMoreCustomers}   columns={customerTableColumns}  selectDisabled={false}  selectedItems={values.customerId}                 setSelectedItems={(val) => {
                  const customerId = Array.isArray(val) ? val[0] : val;
                  setFieldValue("customerId", customerId);                                
                  if (customerId) {
                    setBranchFilters([{ column: "customer.id", value: customerId as string, operator: "EQUAL" }]);
                  }                           
                  if (customerId !== values.customerId) {
                    setFieldValue("storeBranchId", "");
                  }                  
                  setOpenCustomerModal(false);
                }} 
              />
            </GenericModal>
            <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"   title="Select Branch"   open={openBranchModal}  setOpenModal={setOpenBranchModal} >
              <DataGrid  disabledActions={{ add: true }} data={branchesData}  maxHeight="400px"   loading={branchesLoading}  fetchMore={fetchMoreBranches}   columns={storeBranchTableColumns}  selectDisabled={false}   selectedItems={values.storeBranchId} 
                setSelectedItems={(val) => {
                  setFieldValue("storeBranchId", val);
                  setOpenBranchModal(false);
                }} 
              />
            </GenericModal>
            <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"   title="Select Country"   open={openCountryModal}   setOpenModal={setOpenCountryModal} >
              <DataGrid   disabledActions={{ add: true }}   data={countryData}   maxHeight="400px"   loading={countryLoading}  fetchMore={fetchMoreCountry}  columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.countryId} 
                setSelectedItems={(val) => {
                  const countryId = Array.isArray(val) ? val[0] : val;
                  setFieldValue("countryId", countryId);                        
                  if (countryId) {
                    setCityFilters([
                      { column: "areaType", value: "2", operator: "EQUAL" },
                      { column: "parentId", value: countryId as string, operator: "EQUAL" }
                    ]);
                  }                               
                  if (countryId !== values.countryId) {
                    setFieldValue("cityId", "");
                    setFieldValue("districtId", "");
                  }                 
                  setOpenCountryModal(false);
                }} 
              />
            </GenericModal>   
            <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select City" open={openCityModal} setOpenModal={setOpenCityModal}>
              <DataGrid  disabledActions={{ add: true }}   data={cityData}   maxHeight="400px"  loading={cityLoading}   fetchMore={fetchMoreCity}  columns={singleColumnTable}   selectDisabled={false}  selectedItems={values.cityId} 
                setSelectedItems={(val) => {
                  const cityId = Array.isArray(val) ? val[0] : val;
                  setFieldValue("cityId", cityId);                           
                  if (cityId) {
                    setDistrictFilters([
                      { column: "areaType", value: "3", operator: "EQUAL" },
                      { column: "parentId", value: cityId as string, operator: "EQUAL" }
                    ]);
                  }                   
                  if (cityId !== values.cityId) {
                    setFieldValue("districtId", "");
                  }                  
                  setOpenCityModal(false);
                }} 
              />
            </GenericModal>
            <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10" title="Select District" open={openDistrictModal}  setOpenModal={setOpenDistrictModal} >
              <DataGrid  disabledActions={{ add: true }}   data={districtData}  maxHeight="400px"  loading={districtLoading}  fetchMore={fetchMoreDistrict}   columns={singleColumnTable}   selectDisabled={false}  selectedItems={values.districtId} 
                setSelectedItems={(val) => {
                  setFieldValue("districtId", val);
                  setOpenDistrictModal(false);
                }} 
              />
            </GenericModal>
          </Form>
        );
      }}
    </Formik>
  );
};
export default AddressDefinitionCardCreate;