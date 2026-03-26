"use client";
import React, { useCallback, useEffect, useState } from "react";
import createOptions from "@/utils/create-options";
import DataGrid from "@/components/common/data-grid";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import { warehouseTableColumns } from "@/consts/table-columns";
import { EWareHouseEnum, EWarehouseType } from "@/enums/where-house";
import FormikPhoneInput from "@/components/ui/formik/formik-phone-input";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { IWarehouseDefinitionCard } from "@/types/api/stock-management/warehouse-definition-card";
import { warehouseInitialValues, warehouseValidationSchema } from "@/validations/stock-management/ware-house-definition-card";
import { createNewWarehouse, getAllWarehousesWithPagination, PAGE_SIZE } from "@/services/stock-management/warehouse-definition-card";

const WareHouseDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);
  const [warehouses, setWarehouses] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchWarehouses = useCallback(async (page: number, appliedFilters: IFilter[]) => {
    setLoading(true);
    try {
      const { content, page: pageMeta } = await getAllWarehousesWithPagination(page, appliedFilters);
      setWarehouses(content);
      setTotalElements(pageMeta?.totalElements || 0);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchWarehouses(pageNumber, filters);
  }, [fetchWarehouses, pageNumber, filters]);

  const handleFilterChange = useCallback((nextFilters: IFilter[]) => {
    setFilters(nextFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: IWarehouseDefinitionCard) => {
    const warehouseValues:IWarehouseDefinitionCard = { ...values };
    warehouseInitialValues.responsibilityCenterId = null
    warehouseValues.type = EWarehouseType[warehouseValues.type as keyof typeof EWarehouseType];
    warehouseValues.warehouseEnum = EWareHouseEnum[warehouseValues.warehouseEnum as keyof typeof EWareHouseEnum];
    

    const result = await createNewWarehouse(warehouseValues);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchWarehouses(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={warehouses}
        rowKeyField="id"
        loading={loading}
        columns={warehouseTableColumns}
        onAddClick={() => setOpenModal(true)}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
        page={pageNumber}
        setPage={setPageNumber}
        totalElements={totalElements}
        pageSize={PAGE_SIZE}
      />

      <FormModal
        open={openModal}
        onSubmit={handleSubmit}
        setOpenModal={setOpenModal}
        title="Create New Warehouse"
        initialValues={warehouseInitialValues}
        validationSchema={warehouseValidationSchema}
      >
        {() => (
          <div className="px-6 flex flex-col gap-4">
            <FormikInput name="name" label="Name" placeholder="Full name" />
            <FormikAutocompleteCreate
              size="xs"
              label="Type"
              name="type"
              labelKey="label"
              valueKey="value"
              placeholder="Center Warehouse"
              isCreateButtonVisible={false}
              options={createOptions(EWarehouseType)}
            />
            <FormikAutocompleteCreate
              size="xs"
              label="Responsibility Center"
              name="responsibilityCenterId"
              labelKey="label"
              valueKey="value"
              isCreateButtonVisible={false}
              options={[]}
            />
            <FormikPhoneInput name="telNumber" label="Telephone Number" placeholder="(XXX) XXX-XXXX" />
            <FormikAutocompleteCreate
              size="xs"
              label="In a negative movement"
              name="warehouseEnum"
              labelKey="label"
              valueKey="value"
              isCreateButtonVisible={false}
              options={createOptions(EWareHouseEnum)}
            />
            <FormikInput name="address" label="Address" placeholder="Enter address" />
            <FormikInput name="latitude" label="Latitude" placeholder="Enter latitude" />
            <FormikInput name="longitude" label="Longitude" placeholder="Enter longitude" />
            <FormikInput name="totalArea" label="Total Area" placeholder="Enter total area" />
            <FormikInput name="totalVolume" label="Total Volume" placeholder="Enter total volume" />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default WareHouseDefinitionCard;
