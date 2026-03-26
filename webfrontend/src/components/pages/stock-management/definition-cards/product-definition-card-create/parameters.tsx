import { SquareArrowOutUpRight } from "lucide-react";
import React, { useState } from "react";
import DataGrid from "@/components/common/data-grid";
import { IStockItem } from "@/types/api/stock-management";
import { singleColumnTable } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import { getAllTaxes } from "@/services/stock-management/tax";
import FormikSelect from "@/components/ui/formik/formik-select";
import GenericModal from "@/components/common/modal/generic-modal";
import FormikCheckBox from "@/components/ui/formik/formik-checkbox";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllSizeGroups } from "@/services/stock-management/size-group-definition-card";
import { getAllColorGroups } from "@/services/stock-management/color-group-definition-card";
import { IProductCreateValues } from "@/types/api/stock-management/product-definition-card";

interface IProps {
    values: IProductCreateValues;
    setFieldValue: (field: string, value: unknown, shouldValidate?: boolean | undefined) => void;
}

const Parameters = ({ values, setFieldValue }: IProps) => {
  const [openColorGroupModal, setOpenColorGroupModal] = useState(false);
  const [openSizeGroupModal, setOpenSizeGroupModal] = useState(false);

  const { data: TaxData } = useInfiniteFetch<IStockItem>({ fetcher: getAllTaxes,pageSize: 30 });
  const { data: sizeGroupData, loading: sizeGroupLoading, fetchMore: sizeGroupFetchMore, } = useInfiniteFetch<IStockItem>({ fetcher: getAllSizeGroups, pageSize: 30 });
  const { data: colorGroupData, loading: colorGroupLoading, fetchMore: colorGroupFetchMore } = useInfiniteFetch<IStockItem>({ fetcher: getAllColorGroups, pageSize: 30 });

  const sizeGroupName = sizeGroupData?.find((item) => item.id === values.sizeGroupId)?.name || "";
  const colorGroupName = colorGroupData?.find((item) => item.id === values.colorGroupId)?.name || "";

  return (
    <div className="grid grid-cols-1 xl:grid-cols-2 gap-4 mt-4 w-full">
      {/* Product Settings */}
      <div className="rounded-sm border border-gray-200 bg-white p-2">
        <h3 className="text-xs font-medium mb-3 border-b border-gray-200 pb-2">
          Product Settings
        </h3>
        
        <div className="flex flex-wrap gap-4 mb-4">
          <FormikCheckBox name="canBelowZero" label="Can Below Zero" />
          <FormikCheckBox name="weightProduct" label="Weight Product" />
          <FormikCheckBox name="oddOnly" label="Odd Only" />
          <FormikCheckBox name="useExpiredDate" label="Use Expired Date" />
        </div>

        <div className="grid grid-cols-2 gap-2">
          <div>
            <label className="block text-xs mb-1">Minimum Level</label>
            <FormikInput size="xs" name="minLevel" placeholder="Min" type="number" />
          </div>

          <div>
            <label className="block text-xs mb-1">Maximum Level</label>
            <FormikInput size="xs" name="maxLevel" placeholder="Max" type="number" />
          </div>
        </div>
      </div>

      {/* Availability Settings */}
      <div className="paper !p-2">
        <h3 className="text-xs font-medium mb-3 border-b border-gray-200 pb-2"> Availability Settings </h3>

        <div className="flex flex-wrap gap-4">
          <FormikCheckBox name="availableForOrder" label="Available for Order"/>
          <FormikCheckBox name="availableForSale" label="Available for Sale" />
          <FormikCheckBox name="availableForPurchase" label="Available for Purchase" />
          <FormikCheckBox name="availableForReturn" label="Available for Return" />
          <FormikCheckBox name="isDisabled" label="Is Disabled" />
        </div>
      </div>

      {/* Tracking Options */}
      <div className="paper !p-2">
        <h3 className="text-xs font-medium mb-3 border-b border-gray-200 pb-2"> Tracking Options </h3>

        <div className="flex flex-wrap gap-4">
          <FormikCheckBox name="serialNumberTracking" label="Serial Number Tracking" />
          <FormikCheckBox name="trackingPartialNumber" label="Tracking Partial Number" />
          <FormikCheckBox name="trackingByColor" label="Tracking by Color" />
          <FormikCheckBox name="trackingBySize" label="Tracking by Size" />
        </div>

        <div className="flex flex-wrap gap-4 mt-4">
          {values.trackingByColor && (
            <FormikInput readonly name="colorGroupId" className="!w-full" placeholder="Select Color Group" value={colorGroupName} endIcon={
              <SquareArrowOutUpRight
                onClick={() => setOpenColorGroupModal(true)}
                size={14}
              />
            }/>
          )}

          {values.trackingBySize && (
            <FormikInput readonly name="sizeGroupId" className="!w-full" placeholder="Select Size Group" value={sizeGroupName} endIcon={
              <SquareArrowOutUpRight
                onClick={() => setOpenSizeGroupModal(true)}
                size={14}
              />
            }/>
          )}
        </div>
      </div>

      {/* Tax & Margin Configuration */}
      <div className="paper !p-2">
        <h3 className="text-xs font-medium mb-3 border-b border-gray-200 pb-2"> Tax & Margin Configuration </h3>

        <div className="grid grid-cols-2 gap-4">
          <FormikSelect
            size="xs"
            label="Tax rate"
            name="eTaxId"
            
            placeholder="Select Tax Category"
            options={
              TaxData?.map((tax) => ({
                value: tax.id,
                label: tax.name + " - " + tax.taxValue + "%",
              })) || []
            }
          />

          <FormikInput size="xs" name="margin" type="number" label="Margin (%)" placeholder="Enter Margin Percentage"/>

          <FormikInput size="xs" name="taxId" label="Tax number" placeholder="Enter Tax Number"/>
        </div>
      </div>

      <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Color Group" open={openColorGroupModal} setOpenModal={setOpenColorGroupModal}>
        <DataGrid data={colorGroupData} maxHeight="400px" loading={colorGroupLoading} fetchMore={colorGroupFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.colorGroupId} setSelectedItems={(val) => {
          setFieldValue("colorGroupId", val);
          setOpenColorGroupModal(false);
        }} />
      </GenericModal>

      <GenericModal disableSaveBtn size="lg" classes="!bg-black/10" title="Select Size Group" open={openSizeGroupModal} setOpenModal={setOpenSizeGroupModal}>
        <DataGrid data={sizeGroupData} maxHeight="400px" loading={sizeGroupLoading} fetchMore={sizeGroupFetchMore} columns={singleColumnTable} selectDisabled={false} selectedItems={values.sizeGroupId} setSelectedItems={(val) => {
          setFieldValue("sizeGroupId", val);
          setOpenSizeGroupModal(false);
        }}/>
      </GenericModal>
    </div>
  );
};

export default Parameters;
