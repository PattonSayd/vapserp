"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { Form, Formik } from "formik";
import React, { useState, useEffect } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { additionalDetailsColumns, singleColumnTable } from "@/consts/table-columns";
import { getAllDetailKeys } from "@/services/sales-management/definition-cards/customer-definition-card";
import { AdditonalDetailsProps, IAdditionalDetails } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { additionalDetailsCreateInitialValuesForCustomer, additionalDetailsCreateValidationSchemaForCustomer } from "@/validations/sales-management/definiton-cards/customer-definition-card";



const AdditonalDetails = ({ setFieldValue, selectedData, setSelectedData }: AdditonalDetailsProps) => {
  // MODAL STATES
  const [openModal, setOpenModal] = useState(false);
  const [openKeyModal, setOpenKeyModal] = useState(false);
  // FETCH DATA FOR SELECTING FIELDS
  const { data: keyData, loading: keyLoading, fetchMore: keyFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllDetailKeys });
  // SET ADDITIONAL DETAILS
  useEffect(() => {
    setFieldValue("additionalDetails", selectedData);
  }, [selectedData, setFieldValue]);
  // HANDLE ADD ADDITIONAL DETAIL
  const handleAddDetail = (values: typeof additionalDetailsCreateInitialValuesForCustomer, { resetForm }: { resetForm: () => void }) => {
    const selectedDetailKey = keyData.find(r => r.id === values.keyId);
    const newDetail: IAdditionalDetails = {
      id: Date.now().toString(),
      detailKey: selectedDetailKey ? selectedDetailKey.name : "",
      detailValue: values.detailValue,
      storeBranchId: null,
    };
    setSelectedData([...selectedData, newDetail]);
    resetForm();
    setOpenModal(false);
  };

  
  return (
    <div>
      <DataGrid<IAdditionalDetails>
        rowKeyField="id"
        loading={false}
        maxHeight="300px"
        data={selectedData}
        fetchMore={() => {}}
        selectDisabled={true}
        isGroupingEnabled={true}
        columns={additionalDetailsColumns}
        onAddClick={() => setOpenModal(true)}
      />
      <Formik initialValues={additionalDetailsCreateInitialValuesForCustomer} validationSchema={additionalDetailsCreateValidationSchemaForCustomer} onSubmit={handleAddDetail} >
        {({ submitForm, errors, touched, values, setFieldValue: setFormikFieldValue }) => {    
          const keyName = Array.isArray(keyData) && values?.keyId
            ? keyData.find((r: IStockItem) => r.id === values.keyId)?.name ?? values.detailKey ?? ""
            : values.detailKey ?? "";
          return (
            <>
              <GenericModal size="md" disableSaveBtn={true}  classes="!bg-black/10"  title="Add Additional Detail"  open={openModal}  setOpenModal={setOpenModal} onClick={submitForm} >
                <Form>
                  <div className="flex flex-col gap-4 p-4">
                    <div className={`flex gap-2 ${errors?.detailKey && touched?.detailKey ? "items-center" : "items-end"}`}>
                      <FormikInput  readonly  name="detailKey"   className="!w-full"  label="Key"  placeholder="Select Key" value={keyName} endIcon={
                        <SquareArrowOutUpRight
                          onClick={() => setOpenKeyModal(true)}
                          size={14}
                        />
                      }/>
                    </div>
                    <FormikInput  name="detailValue"  label="Value"  placeholder="Enter value" />
                  </div>
                </Form>
              </GenericModal>
              <GenericModal disableSaveBtn size="lg"   classes="!bg-black/10"  title="Select Key"   open={openKeyModal}  setOpenModal={setOpenKeyModal} >
                <DataGrid  disabledActions={{ add: true }}   data={keyData}   maxHeight="400px"  loading={keyLoading}   fetchMore={keyFetchMore}   columns={singleColumnTable}   selectDisabled={false}   selectedItems={values.keyId} 
                  setSelectedItems={(val) => {
                    setFormikFieldValue("keyId", val);
                    const selectedKey = keyData.find(k => k.id === val);
                    setFormikFieldValue("detailKey", selectedKey?.name || "");
                    setOpenKeyModal(false);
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
export default AdditonalDetails;