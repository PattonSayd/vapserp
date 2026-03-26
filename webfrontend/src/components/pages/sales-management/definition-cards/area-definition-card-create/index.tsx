"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Formik, Form } from "formik";
import { EAreaType } from "@/enums/area-type";
import AreaTypeWatcher from "./area-type-watcher";
import createOptions from "@/utils/create-options";
import React, { useState, useEffect } from "react";
import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { IAreaListItem } from "@/types/api/sales-management/definition-cards/area-definition-card";
import { getAllAreas } from "@/services/sales-management/definition-cards/customer-definition-card";
import { createNewArea, PAGE_SIZE } from "@/services/sales-management/definition-cards/area-definition-card";
import { areaInitialValues, areaValidationSchema } from "@/validations/sales-management/definiton-cards/area-definition-card";
import { IAreaCreateValues, IAreaDefinitionCardCreateProps } from "@/types/api/sales-management/definition-cards/area-definition-card";


const AreaDefinitionCardCreate: React.FC<IAreaDefinitionCardCreateProps> = ({ open, setOpenModal, refetchArea }) => {
  // MODAL STATES
  const [openParentAreaModal, setOpenParentAreaModal] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [currentAreaType, setCurrentAreaType] = useState<string>("");
  const [currentParentId, setCurrentParentId] = useState<string>("");
  // FETCHING DATA FOR SELECTING FIELDS
  const { data: areasData, loading: areasLoading, fetchMore: fetchMoreAreas, setFilterState: setAreaFilters } = useInfiniteFetch<IAreaListItem>({  fetcher: getAllAreas,  pageSize: PAGE_SIZE  });
  // SET DEFAULT AREA TYPE FILTER
  useEffect(() => {
    if (!currentAreaType) return;
    const areaTypeMap: Record<string, string> = {
      REGION: "1",
      CITY: "0",
      DISTRICT: "2",
      NEIGHBORHOOD: "3",
    };
    const value = areaTypeMap[currentAreaType];
    setAreaFilters(value ? [{ column: "areaType", value, operator: "EQUAL" }] : []);
  }, [currentAreaType, setAreaFilters]);
  // HANDLE SUBMIT
  const handleSubmit = async (values: IAreaCreateValues, { resetForm }: { resetForm: () => void }) => {
    if (isSubmitting) return; 
    setIsSubmitting(true);
    try {
      const submitData = {
        ...values,
        areaType: EAreaType[values.areaType as keyof typeof EAreaType],
        parentId: values.parentId || null,
      };   
      const result = await createNewArea(submitData);
      if (result.success) {
        resetForm();
        setOpenModal(false);
        setCurrentAreaType("");
        setCurrentParentId("");
        refetchArea();
      }
    } finally {
      setIsSubmitting(false);
    }
  };


  return (
    // FORM SUBMISSION HANDLER
    <Formik onSubmit={handleSubmit} initialValues={areaInitialValues}  validationSchema={areaValidationSchema} enableReinitialize >
      {({ setFieldValue, values, errors, touched, submitForm }) => {
          // GET PARENT AREA NAME
          const parentAreaName = areasData.find((a) => a.id === values.parentId)?.name || "";
          // CHECK IF NEEDS PARENT AREA
          const needsParent = values.areaType && values.areaType !== "COUNTRY";
          // PARENT TYPE MAPPING
          const parentTypeMap: Record<string, { label: string; placeholder: string }> = {
            REGION: { label: "Country", placeholder: "country" },
            CITY: { label: "Region", placeholder: "region" },
            DISTRICT: { label: "City", placeholder: "city" },
            NEIGHBORHOOD: { label: "District", placeholder: "district" },
          };
          const parentType = parentTypeMap[values.areaType] || { label: "Parent Area", placeholder: "parent area" };

          
        return (
          <Form>
            
            <AreaTypeWatcher  currentAreaType={currentAreaType}  setCurrentAreaType={setCurrentAreaType}  currentParentId={currentParentId}  setCurrentParentId={setCurrentParentId} />
           
            <GenericModal  disableSaveBtn={true}  size="md"  classes="!bg-black/10"title="Create Area"   open={open}   setOpenModal={setOpenModal}   onClick={() => !isSubmitting && submitForm()} >
              <div className="grid grid-cols-1 gap-3 p-4">
                  <FormikSelect size="xs"  name="areaType"  label="Area Type" placeholder="Select area type"  options={createOptions(EAreaType)}  disabled={isSubmitting} />
                  {needsParent && (
                    <div className={`flex gap-2 ${errors.parentId && touched.parentId ? "items-center" : "items-end"}`}>
                      <FormikInput  readonly  name="parentId"  className="!w-full" 
                        label={`Parent Area (${parentType.label})`}
                        placeholder={`Select ${parentType.placeholder}`}
                        value={parentAreaName}
                        disabled={isSubmitting}
                        endIcon={
                          <SquareArrowOutUpRight
                            onClick={() => setOpenParentAreaModal(true)}
                            size={14}
                          />
                        }
                      />
                    </div>
                  )}
                <FormikInput  name="code"  label="Code"   placeholder="Enter code"  disabled={isSubmitting}  />              
                <FormikInput  name="name"  label="Name"  placeholder="Enter name" disabled={isSubmitting}  />
                <FormikInput  name="description"  label="Description"   placeholder="Enter description"  disabled={isSubmitting}  />                  
              </div>
              <GenericModal  size="lg"   classes="!bg-black/10" 
                title={`Select ${parentType.label}`}
                open={openParentAreaModal} 
                setOpenModal={setOpenParentAreaModal}
                disableSaveBtn
              >
                <DataGrid  disabledActions={{ add: true }} data={areasData}  maxHeight="400px"  loading={areasLoading}  fetchMore={fetchMoreAreas}  columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.parentId}   setSelectedItems={(val) => {setFieldValue("parentId", val);setOpenParentAreaModal(false);}} 
                />
              </GenericModal>
            </GenericModal>
          </Form>
        );
      }}
    </Formik>
  );
};
export default AreaDefinitionCardCreate;