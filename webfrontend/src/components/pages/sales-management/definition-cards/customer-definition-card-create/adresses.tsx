"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Form, Formik } from "formik";
import React, { useState, useEffect } from "react";
import DataGrid from "@/components/common/data-grid";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { addressesColumns, singleColumnTable } from "@/consts/table-columns";
import { IAreaListItem } from "@/types/api/sales-management/definition-cards/area-definition-card";
import { getAllAreas } from "@/services/sales-management/definition-cards/customer-definition-card";
import { IAddress, IAdressesProps } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { addressCreateInitialValuesForCustomer, addressCreateValidationSchemaForCustomer } from "@/validations/sales-management/definiton-cards/customer-definition-card";


const Adresses = ({ setFieldValue, selectedData, setSelectedData }: IAdressesProps) => {
  // MODAL STATES
  const [openModal, setOpenModal] = useState(false);
  const [openCountryModal, setOpenCountryModal] = useState(false);
  const [openCityModal, setOpenCityModal] = useState(false);
  const [openDistrictModal, setOpenDistrictModal] = useState(false);
  const [selectedCountryId, setSelectedCountryId] = useState<string | null>(null);
  const [selectedCityId, setSelectedCityId] = useState<string | null>(null);
  // FETCH DATA FOR SELECTING FIELDS
  const { data: countryData, loading: countryLoading, fetchMore: countryFetchMore, setFilterState: setCountryFilters } = useInfiniteFetch<IAreaListItem>({ fetcher: getAllAreas, pageSize: 30 });
  const { data: cityData, loading: cityLoading, fetchMore: cityFetchMore, setFilterState: setCityFilters } = useInfiniteFetch<IAreaListItem>({ fetcher: getAllAreas, pageSize: 30 });
  const { data: districtData, loading: districtLoading, fetchMore: districtFetchMore, setFilterState: setDistrictFilters } = useInfiniteFetch<IAreaListItem>({ fetcher: getAllAreas, pageSize: 30 });
  // SET AREA FILTERS
  React.useEffect(() => { setCountryFilters([{ column: "areaType", value: "1", operator: "EQUAL" }]); }, [setCountryFilters]);
  React.useEffect(() => {
    if (selectedCountryId) setCityFilters([{ column: "parentId", value: selectedCountryId, operator: "EQUAL" }, { column: "areaType", value: "2", operator: "EQUAL" }]);
  }, [selectedCountryId, setCityFilters]);
  React.useEffect(() => {
    if (selectedCityId) setDistrictFilters([{ column: "parentId", value: selectedCityId, operator: "EQUAL" }, { column: "areaType", value: "3", operator: "EQUAL" }]);
  }, [selectedCityId, setDistrictFilters]);
  useEffect(() => { setFieldValue("addresses", selectedData); }, [selectedData, setFieldValue]);


  
  const dataWithIndex = selectedData.map((item, index) => ({
    ...item,
    no: index + 1,
  }));
  const handleAddAddress = (values: typeof addressCreateInitialValuesForCustomer, { resetForm }: { resetForm: () => void }) => {
    const selectedCountry = countryData.find((c: IAreaListItem) => c.id === values.countryId);
    const selectedDistrict = districtData.find((d: IAreaListItem) => d.id === values.districtId);
    const selectedCity = cityData.find((c: IAreaListItem) => c.id === values.cityId);

    const newAddress: IAddress = {
      id: Date.now().toString(),
      address: values.address || "",
      country: {
        id: values.countryId || "",
        name: selectedCountry?.name || values.country || "",
      },
      district: {
        id: values.districtId || "",
        name: selectedDistrict?.name || "",
      },
      city: {
        id: values.cityId || "",
        name: selectedCity?.name || values.city || "",
      },
      street: values.street || "",
      buildingNumber: values.buildingNumber || "",
      latitude: values.latitude || "",
      longitude: values.longitude || "",
      postalCode: values.postalCode || "",
      storeBranchId: null,
      addressNo: 0,
      customer: { id: "", name: "" },
      auditable: { deleted: false, createdById: "", createdByName: "" }
    };

    setSelectedData([...selectedData, newAddress]);
    resetForm();
    setOpenModal(false);
  };
  return (
    <div>
      <DataGrid rowKeyField="id" loading={false} maxHeight="300px" data={dataWithIndex}  fetchMore={() => {}} selectDisabled={true}  isGroupingEnabled={true} columns={addressesColumns} onAddClick={() => setOpenModal(true)} />
      <Formik  initialValues={addressCreateInitialValuesForCustomer} validationSchema={addressCreateValidationSchemaForCustomer} onSubmit={handleAddAddress}>
        {({ submitForm, values, errors, touched, setFieldValue: setFormikFieldValue }) => {
          const countryName = countryData.find((c) => c.id === values.countryId)?.name || "";
          const districtName = districtData.find((d) => d.id === values.districtId)?.name || "";
          const cityName = cityData.find((c) => c.id === values.cityId)?.name || "";
          return (
            <>
              <GenericModal disableSaveBtn={true}    size="lg"   classes="!bg-black/10"  title="Add Address"   open={openModal}   setOpenModal={setOpenModal}  onClick={submitForm} >
                <Form>
                  <div className="grid grid-cols-2 gap-4 p-4">
                    <div className="col-span-2">
                      <FormikInput name="address"  label="Address"   placeholder="Enter address" />
                    </div>
                    <div className={`flex gap-2 ${errors.countryId && touched.countryId ? "items-center" : "items-end"}`}>
                      <FormikInput   readonly  name="countryId"  className="!w-full"   label="Country"  placeholder="Select Country"   value={countryName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenCountryModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <div className={`flex gap-2 ${errors.cityId && touched.cityId ? "items-center" : "items-end"}`}>
                      <FormikInput   readonly  name="cityId"   className="!w-full"  label="City"   placeholder="Select City"   value={cityName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => values.countryId && setOpenCityModal(true)}
                          className={!values.countryId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                          size={14}
                        />
                      }/>
                    </div>
                    <div className={`flex gap-2 ${errors.districtId && touched.districtId ? "items-center" : "items-end"}`}>
                      <FormikInput  readonly   name="districtId"   className="!w-full"  label="District"  placeholder="Select District"  value={districtName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => values.cityId && setOpenDistrictModal(true)}
                          className={!values.cityId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikInput  name="street" label="Street"  placeholder="Enter street" />
                    <FormikInput name="buildingNumber" label="Building Number" placeholder="Enter building number"/>
                    <FormikInput type="number" name="latitude" label="Latitude" placeholder="Enter latitude" />
                    <FormikInput type="number" name="longitude" label="Longitude"  placeholder="Enter longitude" />
                    <FormikInput  name="postalCode" label="Postal Code" placeholder="Enter postal code" />
                  </div>
                </Form>
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"  classes="!bg-black/10"  title="Select Country"  open={openCountryModal}  setOpenModal={setOpenCountryModal} >
                <DataGrid  disabledActions={{ add: true }}  data={countryData}  maxHeight="400px"   loading={countryLoading}  fetchMore={countryFetchMore}   columns={singleColumnTable}  selectDisabled={false}   selectedItems={values.countryId} 
                  setSelectedItems={(val) => {
                    const countryId = Array.isArray(val) ? val[0] : val;
                    setFormikFieldValue("countryId", countryId);
                    const selectedCountry = countryData.find(c => c.id === countryId);
                    setFormikFieldValue("country", selectedCountry?.name || "");
                    setSelectedCountryId(countryId);      
                    setFormikFieldValue("cityId", "");
                    setFormikFieldValue("city", "");
                    setFormikFieldValue("districtId", "");
                    setSelectedCityId(null);
                    setOpenCountryModal(false);
                  }} 
                />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg" classes="!bg-black/10"   title="Select City"  open={openCityModal}   setOpenModal={setOpenCityModal}>
                <DataGrid  disabledActions={{ add: true }}   data={cityData}  maxHeight="400px"  loading={cityLoading}   fetchMore={cityFetchMore}   columns={singleColumnTable}  selectDisabled={false}   selectedItems={values.cityId} 
                  setSelectedItems={(val) => {
                    const cityId = Array.isArray(val) ? val[0] : val;
                    setFormikFieldValue("cityId", cityId);
                    const selectedCity = cityData.find(c => c.id === cityId);
                    setFormikFieldValue("city", selectedCity?.name || "");
                    setSelectedCityId(cityId);
                    setFormikFieldValue("districtId", "");
                    setOpenCityModal(false);
                  }} 
                />
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"   title="Select District"   open={openDistrictModal}   setOpenModal={setOpenDistrictModal} >
                <DataGrid  disabledActions={{ add: true }}  data={districtData}  maxHeight="400px"  loading={districtLoading}   fetchMore={districtFetchMore}   columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.districtId} 
                  setSelectedItems={(val) => {
                    const districtId = Array.isArray(val) ? val[0] : val;
                    setFormikFieldValue("districtId", districtId);
                    setOpenDistrictModal(false);
                  }} 
                />
              </GenericModal>
            </>
          );
        }}
      </Formik>
    </div>
  );
};
export default Adresses;