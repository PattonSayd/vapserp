"use client";
import { Formik, Form } from "formik";
import { toast } from "react-toastify";
import Button from "@/components/ui/button";
import React, { useEffect, useState } from "react";
import createOptions from "@/utils/create-options";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import ColorPicker from "@/components/common/color-picker";
import { Upload, SquareArrowOutUpRight } from "lucide-react";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllTaxes, ITaxItem } from "@/services/stock-management/tax";
import { singleColumnTable, taxItemTableColumns } from "@/consts/table-columns";
import { IAppSettings, IOrganizationParametersFormValues } from "@/types/api/settings/app-settings";
import { DateFormatEnum, DecimalPrecisionEnum, CostingMethodEnum } from "@/enums/settings";
import { getAppSettings, getIndustryOptions, updateAppSettings } from "@/services/settings/app-settings";
import { getAllAreas, PAGE_SIZE } from "@/services/sales-management/definition-cards/customer-definition-card";
import { organizationParametersInitialValues, organizationParametersValidationSchema, } from "@/validations/settings/organization-parameters";

const decimalPrecisionOptions = Object.entries(DecimalPrecisionEnum)
  .filter(([, value]) => typeof value === "number")
  .map(([key, value]) => ({
    value: key,
    label: value.toString(),
  }));

const dateFormatOptions: IStockItem[] = Object.values(DateFormatEnum).map(
  (format) => ({
    id: format,
    name: format,
  })
);

const formatCurrencyDisplay = (currency?: IAppSettings["defaultCurrency"]) => {
  if (!currency) return "";
  return [currency.name, currency.code, currency.symbol].filter(Boolean).join(", ");
};

const OrganizationParameters = () => {
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [initialValues, setInitialValues] = useState<IOrganizationParametersFormValues>(organizationParametersInitialValues);
  const [settingsId, setSettingsId] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState<boolean>(true);
  const [openIndustryModal, setOpenIndustryModal] = useState(false);
  const [openCountryModal, setOpenCountryModal] = useState(false);
  const [openTaxModal, setOpenTaxModal] = useState(false);
  const [openDateFormatModal, setOpenDateFormatModal] = useState(false);
  const [openCityModal, setOpenCityModal] = useState(false);
  const [openDistrictModal, setOpenDistrictModal] = useState(false);
  const { data: industryOptions = [], loading: industryLoading, fetchMore: fetchMoreIndustryOptions } = useInfiniteFetch<IStockItem>({ fetcher: getIndustryOptions });
  const { data: countryData = [], loading: countryLoading, fetchMore: fetchMoreCountry, setFilterState: setCountryFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: PAGE_SIZE, });
  const { data: cityData = [], loading: cityLoading, fetchMore: fetchMoreCity, setFilterState: setCityFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: PAGE_SIZE, });
  const { data: regionData = [], loading: regionLoading, fetchMore: fetchMoreRegion, setFilterState: setRegionFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllAreas, pageSize: PAGE_SIZE, });
  const { data: taxListData = [], loading: taxListLoading, fetchMore: taxListFetchMore } = useInfiniteFetch<ITaxItem>({ fetcher: getAllTaxes, pageSize: 30 });


  useEffect(() => {
    setCountryFilters([{ column: "areaType", value: "1", operator: "EQUAL" }]);
  }, [setCountryFilters]);

  const fetchSettings = async () => {
    try {
      const data = await getAppSettings();
      if (!data) return;
      setSettingsId(data.id ?? null);
      const nextInitial: IOrganizationParametersFormValues = {
        industry: data.industry ?? "",
        country: data.country ?? "",
        city: data.city ?? null,
        region: data.region ?? null,
        address: data.address ?? null,
        defaultCurrencyId: formatCurrencyDisplay(data.defaultCurrency),
        tax: data.tax?.toString() ?? "",
        costingMethod:
          data.costingMethod !== undefined && data.costingMethod !== null
            ? CostingMethodEnum[data.costingMethod] ?? ""
            : "",
        dateFormat: data.dateFormat ?? "",
        decimalPlaces:
          data.decimalPlaces !== undefined && data.decimalPlaces !== null
            ? DecimalPrecisionEnum[data.decimalPlaces] ?? ""
            : "",
        brandColor: data.brandColor ?? null,
      };
      setInitialValues(nextInitial);
    } catch (error) {
      console.error(error);
    } finally {
      setIsLoading(false);
    }
  };

  useEffect(() => {
    fetchSettings();
  }, [setCountryFilters, setCityFilters, setRegionFilters]);

  return (
    <div className="bg-white h-full">
      <div>
        {isLoading ? (
          <div className="p-6 text-center text-sm text-gray-500">Yüklənir...</div>
        ) : (
          <Formik initialValues={initialValues} enableReinitialize validationSchema={organizationParametersValidationSchema}
            onSubmit={async (values: IOrganizationParametersFormValues) => {
              if (!settingsId) return;
              setIsSubmitting(true);
              const payload: Record<string, string | number | null> = {};
              const updatePayloadIfChanged = <K extends keyof IOrganizationParametersFormValues>(
                field: K,
                transform?: (val: IOrganizationParametersFormValues[K]) => string | number | null
              ) => {
                if (values[field] === initialValues[field]) return;
                const transformedValue = transform
                  ? transform(values[field])
                  : (typeof values[field] === "string"
                    ? (values[field] as string) || null
                    : values[field] ?? null);

                payload[field as string] = transformedValue as string | number | null;
              };
              updatePayloadIfChanged("country")
              updatePayloadIfChanged("city")
              updatePayloadIfChanged("region")
              updatePayloadIfChanged("industry", (val) => (val as string) || "")
              updatePayloadIfChanged("dateFormat", (val) => (val as string) || "")
              updatePayloadIfChanged("costingMethod", (val) => val ? CostingMethodEnum[val as keyof typeof CostingMethodEnum] ?? null : null)
              updatePayloadIfChanged("tax", (val) => (val ? Number(val) : null))
              updatePayloadIfChanged("decimalPlaces", (val) => val ? DecimalPrecisionEnum[val as keyof typeof DecimalPrecisionEnum] ?? null : null)
              updatePayloadIfChanged("address")
              updatePayloadIfChanged("brandColor")
              if (Object.keys(payload).length === 0) {
                setIsSubmitting(false);
                return;
              }
              try {
                await updateAppSettings(settingsId, payload);
                toast.success("Uğurla yeniləndi");
                await fetchSettings();
              } catch (error) {
                console.error("Failed to update settings:", error);
                toast.error("Yeniləmə zamanı xəta baş verdi");
              } finally {
                setIsSubmitting(false);
              }
            }}
          >
            {({ values, setFieldValue, setFieldTouched, setFieldError, errors, touched }) => {
              const industryLabel = values.industry || "";
              const countryName = values.country || "";
              const taxListName = values.tax ? `${values.tax}%` : "";
              const cityName = values.city || "";
              const districtName = values.region || "";
              const isCityDisabled = !values.country || isSubmitting;
              const isDistrictDisabled = !values.city || isSubmitting;
              return (
                <Form className="space-y-8">
                  <div>
                    {/* form hissesi */}
                    <div>
                      <div>
                        <div className="grid grid-cols-5  gap-4 items-start">
                          <FormikInput readonly name="industry" label="Industry *" placeholder="Select Industry" value={industryLabel} endIcon={<SquareArrowOutUpRight onClick={() => setOpenIndustryModal(true)} size={14} className="cursor-pointer" />} />
                          <FormikInput readonly name="country" label="Country *" placeholder="Select Country" value={countryName} endIcon={<SquareArrowOutUpRight onClick={() => setOpenCountryModal(true)} size={14} className="cursor-pointer" />} />
                          <div className={`flex gap-2 ${errors.city && touched.city ? "items-center" : "items-end"}`}>
                            <FormikInput readonly name="city" className={`!w-full ${isCityDisabled ? "cursor-not-allowed" : ""}`} label="City" value={cityName} disabled={isCityDisabled} placeholder={!values.country ? "Select country first" : "Select City"}
                              endIcon={
                                <SquareArrowOutUpRight
                                  onClick={() => !isCityDisabled && setOpenCityModal(true)}
                                  size={14}
                                  className={isCityDisabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                                />}
                            />
                          </div>
                          <div className={`flex gap-2 ${errors.region && touched.region ? "items-center" : "items-end"}`}>
                            <FormikInput readonly name="region" value={districtName} disabled={isDistrictDisabled} className={`!w-full ${isDistrictDisabled ? "cursor-not-allowed" : ""}`} label="District" placeholder={!values.city ? "Select city first" : "Select region"}
                              endIcon={
                                <SquareArrowOutUpRight
                                  onClick={() => !isDistrictDisabled && setOpenDistrictModal(true)}
                                  size={14}
                                  className={isDistrictDisabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                                />
                              } />
                          </div>
                          <FormikInput name="address" label="Address" placeholder="Enter your address" />
<FormikInput readonly disabled name="defaultCurrencyId" label="Main Currency *" placeholder="Main Currency" value={values.defaultCurrencyId} />
                            <FormikInput readonly name="tax" label="Tax (%) *" placeholder="Select Tax" value={taxListName} endIcon={<SquareArrowOutUpRight onClick={() => setOpenTaxModal(true)} size={14} className="cursor-pointer" />} />
                            <FormikSelect size="xs" name="costingMethod" label="Costing Method" options={createOptions(CostingMethodEnum)} />
                             <FormikInput readonly name="dateFormat" label="Date Format *" placeholder="Select Date Format" value={dateFormatOptions.find((opt) => opt.id === values.dateFormat)?.name || ""}
                              endIcon={
                                <SquareArrowOutUpRight
                                  onClick={() => setOpenDateFormatModal(true)}
                                  size={14}
                                  className="cursor-pointer"
                                />
                              }
                            />
                            <FormikSelect size="xs" name="decimalPlaces" label="Decimal Precision" options={decimalPrecisionOptions} />
                        </div>
                      </div>
       
                    </div>
                    {/* sekil ve reng paleti hissesi */}
                    <div className="grid grid-cols-[300px_300px] gap-4 mt-8">
                      <div className="mb-2">
                        <label className="block text-xs font-medium text-gray-700 mb-2">Company Logo</label>
                        <div className="border-2 border-dashed border-gray-300 h-30  rounded-md p-2 text-center bg-gray-50">
                          <div className="space-y-1">
                            <Upload className="mx-auto h-4 w-4 text-blue-600" />
                            <p className="text-sm font-medium text-gray-700"> Upload your company logo </p>
                            <p className="text-xs text-gray-500">PNG, JPG, SVG, up to 5 MB</p>
                            <label htmlFor="logo-upload" className="inline-block mt-2">
                              <input id="logo-upload" type="file" accept="image/png,image/jpeg,image/jpg,image/svg+xml" className="hidden" />
                              <span className="inline-flex items-center px-2 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 cursor-pointer"> Choose File </span>
                            </label>
                          </div>
                        </div>
                      </div>
                      <div className="flex gap-2 ">
                        <div className="w-[74%] ">
                          <label className="block text-xs font-medium text-gray-700 mb-2"> Brand Color </label>
                        <ColorPicker value={values.brandColor || "#0355F9"} onChange={(val) => setFieldValue("brandColor", val)} />
                        </div>
                        <div className="w-[24%]">
                        <FormikInput  name="brandColor" label="Hex Code" placeholder="#0355F9" />
</div>
                      </div>
                    </div>

                    {/* modallar hissesi */}
                    <GenericModal size="lg" disableSaveBtn title="Select Industry" classes="!bg-black/10" open={openIndustryModal} setOpenModal={setOpenIndustryModal} >
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={industryOptions}
                        maxHeight="400px"
                        loading={industryLoading}
                        fetchMore={fetchMoreIndustryOptions}
                        columns={singleColumnTable}
                        selectDisabled={false}
                        selectedItems={industryOptions.find((opt) => opt.name === values.industry)?.id}
                        setSelectedItems={(val) => {
                          const industryId = Array.isArray(val) ? val[0] : val;
                          const industry = industryOptions.find((opt) => opt.id === industryId);
                          setFieldValue("industry", industry?.name ?? "");
                          setFieldTouched("industry", true, false);
                          setFieldError("industry", undefined);
                          setOpenIndustryModal(false);
                        }}
                      />
                    </GenericModal>
                    <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Country" open={openCountryModal} setOpenModal={setOpenCountryModal} >
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={countryData}
                        maxHeight="400px"
                        loading={countryLoading}
                        fetchMore={fetchMoreCountry}
                        columns={singleColumnTable}
                        selectDisabled={false}
                        selectedItems={countryData.find((c) => c.name === values.country)?.id}
                        setSelectedItems={(val) => {
                          const countryId = Array.isArray(val) ? val[0] : val;
                          const country = countryData.find((c) => c.id === countryId);
                          setFieldValue("country", country?.name ?? "");
                          setFieldTouched("country", true, false);
                          setFieldError("country", undefined);
                          if (countryId) {
                            setCityFilters([
                              { column: "areaType", value: "2", operator: "EQUAL" },
                              { column: "parentId", value: countryId as string, operator: "EQUAL" }
                            ]);
                          }
                          if (country?.name !== values.country) {
                            setFieldValue("city", null);
                            setFieldValue("region", null);
                          }
                          setOpenCountryModal(false);
                        }}
                      />
                    </GenericModal>
                    <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select City" open={openCityModal} setOpenModal={setOpenCityModal}>
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={cityData}
                        maxHeight="400px"
                        loading={cityLoading}
                        fetchMore={fetchMoreCity}
                        columns={singleColumnTable}
                        selectDisabled={false}
                        selectedItems={cityData.find((c) => c.name === values.city)?.id}
                        setSelectedItems={(val) => {
                          const cityId = Array.isArray(val) ? val[0] : val;
                          const city = cityData.find((c) => c.id === cityId);
                          setFieldValue("city", city?.name ?? null);
                          setFieldTouched("city", true, false);
                          if (cityId) {
                            setRegionFilters([
                              { column: "areaType", value: "3", operator: "EQUAL" },
                              { column: "parentId", value: cityId as string, operator: "EQUAL" }
                            ]);
                          }
                          if (city?.name !== values.city) {
                            setFieldValue("region", null);
                          }
                          setOpenCityModal(false);
                        }}
                      />
                    </GenericModal>
                    <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select District" open={openDistrictModal} setOpenModal={setOpenDistrictModal} >
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={regionData}
                        maxHeight="400px"
                        loading={regionLoading}
                        fetchMore={fetchMoreRegion}
                        columns={singleColumnTable}
                        selectDisabled={false}
                        selectedItems={regionData.find((d) => d.name === values.region)?.id}
                        setSelectedItems={(val) => {
                          const districtId = Array.isArray(val) ? val[0] : val;
                          const region = regionData.find((d) => d.id === districtId);
                          setFieldValue("region", region?.name ?? null);
                          setFieldTouched("region", true, false);
                          setOpenDistrictModal(false);
                        }}
                      />
                    </GenericModal>
                    <GenericModal size="lg" disableSaveBtn title="Select Tax Rate" classes="!bg-black/10" open={openTaxModal} setOpenModal={setOpenTaxModal}>
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={taxListData}
                        maxHeight="400px"
                        loading={taxListLoading}
                        fetchMore={taxListFetchMore}
                        columns={taxItemTableColumns}
                        selectDisabled={false}
                        selectedItems={taxListData.find((item) => item.taxValue?.toString() === values.tax)?.id}
                        setSelectedItems={(val) => {
                          const selectedId = Array.isArray(val) ? val[0] : val;
                          const selected = taxListData.find(
                            (item) => item.id === selectedId
                          );
                          setFieldValue("tax", selected?.taxValue?.toString() || "");
                          setFieldTouched("tax", true, false);
                          setFieldError("tax", undefined);
                          setOpenTaxModal(false);
                        }}
                      />
                    </GenericModal>
                    <GenericModal size="lg" disableSaveBtn title="Select Date Format" classes="!bg-black/10" open={openDateFormatModal} setOpenModal={setOpenDateFormatModal} >
                      <DataGrid
                        disabledActions={{ add: true }}
                        data={dateFormatOptions}
                        maxHeight="400px"
                        loading={false}
                        fetchMore={() => { }}
                        columns={singleColumnTable}
                        selectDisabled={false}
                        selectedItems={values.dateFormat}
                        setSelectedItems={(val) => {
                          setFieldValue("dateFormat", val);
                          setFieldTouched("dateFormat", true, false);
                          setFieldError("dateFormat", undefined);
                          setOpenDateFormatModal(false);
                        }}
                      />
                    </GenericModal>
                  </div>
                  <div className="flex justify-end gap-3 p-6 rounded-b-lg border-t border-gray-200 bg-[#F2F5FC]">
                    <Button type="button" classes="px-6 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 ">Cancel </Button>
                    <Button type="submit" classes="px-6 py-2  text-white rounded-md text-sm font-medium  flex items-center gap-2" >Save </Button>
                  </div>
                </Form>
              )
            }}
          </Formik>
        )}
      </div>
    </div>
  );
};
export default OrganizationParameters;