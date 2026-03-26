import Branches from "./branches";
import Adresses from "./adresses";
import { SquareArrowOutUpRight } from "lucide-react";
import { Form, Formik } from "formik";
// import { toast } from "react-toastify";
import React, { useState } from "react";
import Button from "@/components/ui/button";
import createOptions from "@/utils/create-options";
import AdditonalDetails from "./additonal-details";
import MainGroupWatcher from "./main-group-watcher";
import DataGrid from "@/components/common/data-grid";
import BranchErrorWatcher from "./branch-error-watcher";
import { IStockItem } from "@/types/api/stock-management";
import ImageUpload from "@/components/common/image-upload";
import ChainOfStoresWatcher from "./chain-of-stores-watcher";
import InternalTabs from "@/components/common/internal-tabs";
import FormikInput from "@/components/ui/formik/formik-input";
import { getAllTaxes } from "@/services/stock-management/tax";
import FormikSelect from "@/components/ui/formik/formik-select";
import GenericModal from "@/components/common/modal/generic-modal";
import FormikCheckBox from "@/components/ui/formik/formik-checkbox";
import { getAllCurrencies } from "@/services/stock-management/currency";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { ECustomerBusinessType, ECustomerPartyType } from "@/enums/customer";
import { singleColumnTable, subGroupTableColumns } from "@/consts/table-columns";
import { getAllPriceTypes } from "@/services/stock-management/price-list-definition-card";
import { getAllCustomerSubGroups } from "@/services/sales-management/definition-cards/customer-sub-group-definition-card";
import { getAllCustomerMainGroups } from "@/services/sales-management/definition-cards/customer-main-group-definition-card";
import { createNewCustomer, getAllAreas, getAllRepresentatives } from "@/services/sales-management/definition-cards/customer-definition-card";
import { customerDefinitionInitialValues, customerDefinitionValidationSchema } from "@/validations/sales-management/definiton-cards/customer-definition-card";
import { ICustomerCreateValues, IAdditionalDetails, ISelectedBranches, IAddress } from "@/types/api/sales-management/definition-cards/customer-definition-card";


const CustomerDefinitionCardCreate = () => {
  const [activeTab, setActiveTab] = useState(0);
  // MODALLAR STATE START
  const [openCurrencyModal, setOpenCurrencyModal] = useState(false);
  const [openMainGroupModal, setOpenMainGroupModal] = useState(false);
  const [openSubGroupModal, setOpenSubGroupModal] = useState(false);
  const [openRegionModal, setOpenRegionModal] = useState(false);
  const [openRepresentativeModal, setOpenRepresentativeModal] = useState(false);
  const [openPriceListModal, setOpenPriceListModal] = useState(false);
  const [openTaxListModal, setOpenTaxListModal] = useState(false);
  const [openErrorModal, setOpenErrorModal] = useState(false);
  const [errorMessage, setErrorMessage] = useState("");
  const [detailsData, setDetailsData] = useState<IAdditionalDetails[] | []>([]);
  const [addressesData, setAddressesData] = useState<IAddress[]>([]);
  const [branchesData, setBranchesData] = useState<ISelectedBranches[] | []>([]);
  // MODALLAR STATE END
  // FETCH DATA STATE START
  const { data: currencyData, loading: currencyLoading, fetchMore: currencyFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllCurrencies, pageSize: 30 });
  const { data: mainGroupData, loading: mainGroupLoading, fetchMore: mainGroupFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllCustomerMainGroups, pageSize: 30 });
  const { data: subGroupData, loading: subGroupLoading, fetchMore: subGroupFetchMore, setFilterState: setSubGroupFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllCustomerSubGroups, pageSize: 30 });
  const { data: regionData, loading: regionLoading, fetchMore: regionFetchMore, setFilterState: setRegionFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas,  pageSize: 30});
  const { data: representativeData, loading: representativeLoading, fetchMore: representativeFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllRepresentatives, pageSize: 30 });
  const { data: priceListData, loading: priceListLoading, fetchMore: priceListFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllPriceTypes, pageSize: 30 });
  const { data: taxListData, loading: taxListLoading, fetchMore: taxListFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllTaxes, pageSize: 30 });
  // FETCH DATA STATE END
  React.useEffect(() => {
    setRegionFilters([
      {
        column: "areaType",
        value: "0",
        operator: "EQUAL"
      }
    ]);
  }, [setRegionFilters]); 
  return (
    <div>
      <Formik 
        initialValues={customerDefinitionInitialValues}
       validationSchema={customerDefinitionValidationSchema}
        onSubmit={async (values, { resetForm }: { resetForm: () => void }) => {
          const data: ICustomerCreateValues = { ...values }
          data.partyType = ECustomerPartyType[data?.partyType as keyof typeof ECustomerPartyType];
          data.businessType = ECustomerBusinessType[data?.businessType as keyof typeof ECustomerBusinessType];
          const transformedDetails = data.additionalDetails.map(detail => ({
            detailKey: detail.detailKey,
            detailValue: detail.detailValue,
            storeBranchId: null,
          }));
          // TRANSFORM ADDRESSES
          const transformedAddresses = Array.isArray(data.addresses) ? data.addresses.map((address: {
            address: string;
            country: { id: string };
            district: { id: string };
            city: { id: string };
            street: string;
            buildingNumber: string;
            latitude: string;
            longitude: string;
            postalCode: string;
          }) => ({
            address: address.address,
            countryId: address.country.id,
            districtId: address.district.id,
            cityId: address.city.id,
            street: address.street,
            buildingNumber: address.buildingNumber,
            latitude: address.latitude,
            longitude: address.longitude,
            postalCode: address.postalCode,
            storeBranchId: null,
          })) : [];
          // TRANSFORM BRANCHES
          const transformedBranches = (data.branches as ISelectedBranches[]).map(branch => ({
            code: branch.code,
            name: branch.fullName,
            tin: branch.tin,
            representativeId: branch.representative.id,
            regionId: branch.region.id,
            customerId:null
          }));
          // CREATE API DATA
          const apiData = {
            ...data,
            additionalDetails: transformedDetails,
            addresses: transformedAddresses,
            branches: transformedBranches,
          };
          // CREATE CUSTOMER
          const result = await createNewCustomer(apiData as unknown as ICustomerCreateValues);
          if (result.success) {
            resetForm();
            setActiveTab(0);
            setDetailsData([]);
            setAddressesData([]);
            setBranchesData([]);
          }
        }}
      >
        {({ values, errors, touched, setFieldValue }) => {
          // GET CURRENCY NAME
          const currency = currencyData.find((b) => b.id === values.currencyId)?.name || "";
          // GET MAIN GROUP NAME
          const mainGroupName = mainGroupData.find((m) => m.id === values.mainGroupId)?.name || "";
          // GET SUB GROUP NAME
          const subGroupName = subGroupData.find((s) => s.id === values.subGroupId)?.name || "";
          // GET REGION NAME
          const regionName = regionData.find((s) => s.id === values.regionId)?.name || "";
          // GET REPRESENTATIVE NAME
          const representativeName = representativeData.find((s) => s.id === values.representativeId)?.name || "";
          // GET PRICE LIST NAME
          const priceListName = priceListData.find((c) => c.id === values.priceTypeId)?.name || "";
          // GET TAX LIST NAME
          const taxListName = taxListData.find((c) => c.id === values.omvTaxTypeId)?.name || "";
          // GET CUSTOMER TABS
          const customerTabs = [
            { key: 0, name: "Additonal Details", component: <AdditonalDetails selectedData={detailsData} setSelectedData={setDetailsData} setFieldValue={setFieldValue} /> },
            { key: 1, name: "Adresses", component: <Adresses selectedData={addressesData} setSelectedData={setAddressesData} setFieldValue={setFieldValue} /> },
            { key: 2, name: "Branches", disabled: !values.chainOfStores,  title: !values.chainOfStores ? "Aktivləşdirmək üçün Chain Of Stores-a klikləyin" : undefined, component: <Branches selectedData={branchesData} setSelectedData={setBranchesData} setFieldValue={setFieldValue} defaultTin={values.tin} defaultRepresentativeId={values.representativeId} defaultRegionId={values.regionId} /> },
          ]
          return (
            <div className="relative pb-[50px]">
              <Form>
                <MainGroupWatcher setSubGroupFilters={setSubGroupFilters} />
                <ChainOfStoresWatcher activeTab={activeTab} setActiveTab={setActiveTab} />
                <BranchErrorWatcher setErrorMessage={setErrorMessage} setOpenErrorModal={setOpenErrorModal} />
                <div className="flex flex-col  xl:flex-row  gap-[40px]">
                  <div className="grid grid-cols-2 xl:grid-cols-2 gap-x-[50px] gap-y-3 xl:w-[65%] w-full items-start">
                    <FormikInput name="code" label="Code" placeholder="Code" />
                    <div className={`flex gap-2 ${errors.subGroupId && touched.subGroupId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="subGroupId" className="!w-full" label="Sub Group" placeholder="Sub Group" value={subGroupName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => values.mainGroupId && setOpenSubGroupModal(true)}
                          className={!values.mainGroupId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikInput name="name" label="Full Name" placeholder="Full Name" />
                    <div className={`flex gap-2 ${errors.regionId && touched.regionId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="regionId" className="!w-full" label="Area" placeholder="Area" value={regionName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenRegionModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikSelect size="xs" name="partyType" label="Customer Type" options={createOptions(ECustomerPartyType)} />
                    <div className={`flex gap-2 ${errors.representativeId && touched.representativeId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="representativeId" className="!w-full" label="Representative" placeholder="Representative" value={representativeName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenRepresentativeModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikSelect size="xs" name="businessType" label="Movement Type" options={createOptions(ECustomerBusinessType)} />
                    <div className={`flex gap-2 ${errors.priceTypeId && touched.priceTypeId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="priceTypeId" className="!w-full" label="Price list No" placeholder="Price list No" value={priceListName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenPriceListModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <div className={`flex  gap-2 ${errors.currencyId && touched.currencyId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="currencyId" className="!w-full" label="Main Currency" placeholder="AZN" value={currency} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenCurrencyModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikInput name="tin" label="Tin" placeholder="Tin" />
                    <div className={`flex gap-2 ${errors.mainGroupId && touched.mainGroupId ? "items-center" : "items-end"}`}>
                      <FormikInput readonly name="mainGroupId" className="!w-full" label="Main Group" placeholder="Select Main Group" value={mainGroupName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenMainGroupModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                  <div className={`flex gap-2 ${errors.omvTaxTypeId && touched.omvTaxTypeId ? "items-center" : "items-end"}`}>
                    <FormikInput readonly name="omvTaxTypeId" className="!w-full" label="PP Tax Type" placeholder="PP Tax Type" value={taxListName} endIcon={
                      <SquareArrowOutUpRight
                        onClick={() => setOpenTaxListModal(true)}
                        size={14}
                      />
                    }/>
                  </div>
                    <FormikCheckBox name="chainOfStores" label="Chain Of Stores" />
                  </div>
                  <ImageUpload />
                </div>
                <div className="flex justify-end mt-4 gap-2 absolute bottom-0 right-0">
                  <Button type="button" classes="!bg-transparent !text-black border-1 border-gray-200 px-4 py-1.5">Cancel</Button>
                  <Button type="submit" classes="px-4 py-1.5">Save</Button>
                </div>
                {/******************************** Modals and Data Grid ********************************/}
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Main Group" open={openMainGroupModal} setOpenModal={setOpenMainGroupModal}>
                  <DataGrid disabledActions={{ add: true }} data={mainGroupData} maxHeight="400px" loading={mainGroupLoading} fetchMore={mainGroupFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.mainGroupId} 
                       setSelectedItems={(val) => {
                    setFieldValue("mainGroupId",val as string)
                    setOpenMainGroupModal(false)
                  }}    
                   />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Area" open={openRegionModal} setOpenModal={setOpenRegionModal}>
                  <DataGrid disabledActions={{ add: true }} data={regionData} maxHeight="400px" loading={regionLoading} fetchMore={regionFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.regionId}
                    setSelectedItems={(val) => {
                    setFieldValue("regionId",val as string)
                    setOpenRegionModal(false)
                  }} 
                 
            />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Sub Group" open={openSubGroupModal} setOpenModal={setOpenSubGroupModal}>
                  <DataGrid disabledActions={{ add: true }} data={subGroupData} maxHeight="400px" loading={subGroupLoading} fetchMore={subGroupFetchMore} columns={subGroupTableColumns} selectDisabled={false} selectedItems={values.subGroupId} 
                     setSelectedItems={(val) => {
                    setFieldValue("subGroupId",val as string)
                    setOpenSubGroupModal(false)
                  }} 
                  />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Currency" open={openCurrencyModal} setOpenModal={setOpenCurrencyModal}>
                  <DataGrid disabledActions={{ add: true }} data={currencyData} maxHeight="400px" loading={currencyLoading} fetchMore={currencyFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.currencyId}
                   setSelectedItems={(val) => {
                    setFieldValue("currencyId",val as string)
                    setOpenCurrencyModal(false)
                  }} 
                   />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Representative" open={openRepresentativeModal} setOpenModal={setOpenRepresentativeModal}>
                  <DataGrid disabledActions={{ add: true }} data={representativeData} maxHeight="400px" loading={representativeLoading} fetchMore={representativeFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.representativeId} 
                    setSelectedItems={(val) => {
                    setFieldValue("representativeId",val as string)
                    setOpenRepresentativeModal(false)
                  }} 
                />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Price List" open={openPriceListModal} setOpenModal={setOpenPriceListModal}>
                  <DataGrid disabledActions={{ add: true }} data={priceListData} maxHeight="400px" loading={priceListLoading} fetchMore={priceListFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.priceTypeId}
                     setSelectedItems={(val) => {
                    setFieldValue("priceTypeId",val as string)
                    setOpenPriceListModal(false)
                  }} 
                  />
                </GenericModal>
                <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select PP Tax Type" open={openTaxListModal} setOpenModal={setOpenTaxListModal}>
                  <DataGrid disabledActions={{ add: true }} data={taxListData} maxHeight="400px" loading={taxListLoading} fetchMore={taxListFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.omvTaxTypeId || ""}
                     setSelectedItems={(val) => {
                    setFieldValue("omvTaxTypeId",val as string)
                    setOpenTaxListModal(false)
                  }} 
       />
                </GenericModal>
              </Form>
              <InternalTabs activeTab={activeTab} setActiveTab={setActiveTab} tabs={customerTabs} />
            </div>
          )
        }}
      </Formik>
      <GenericModal size="sm" classes="!bg-black/10" title="Validation Error" open={openErrorModal} setOpenModal={setOpenErrorModal}  onClick={() => setOpenErrorModal(false)} >
        <div className="p-6 text-center">
          <div className="mb-4 text-red-500 text-lg">⚠️</div>
          <p className="text-gray-700">{errorMessage}</p>
        </div>
      </GenericModal>
    </div>
  );
};
export default CustomerDefinitionCardCreate;