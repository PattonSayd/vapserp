"use client";
import React from "react";
import { EUnitType } from "@/enums/unit-types";
import createOptions from "@/utils/create-options";
import DataGrid from "@/components/common/data-grid";
import { unitTableColumns } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IUnitType } from "@/types/api/stock-management/unit-definition-card";
import { unitInitialValues, unitValidationSchema } from "@/validations/stock-management/unit-definition-card";
import { createNewUnit, getAllUnitsWithPagination, PAGE_SIZE } from "@/services/stock-management/unit-definition-card";

const UnitDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [units, setUnits] = React.useState<IStockItem[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchUnits = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllUnitsWithPagination(page, currentFilters);
        setUnits(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchUnits(pageNumber, filters);
  }, [fetchUnits, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: IUnitType) => {
    values.unitType = +(EUnitType[values.unitType as keyof typeof EUnitType]);

    const result = await createNewUnit(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchUnits(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={units}
        rowKeyField="id"
        loading={loading}
        columns={unitTableColumns}
        onAddClick={() => setOpenModal(true)}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />

      <FormModal open={openModal} setOpenModal={setOpenModal} title="Create New Unit" onSubmit={handleSubmit} initialValues={unitInitialValues} validationSchema={unitValidationSchema}>
        {() => (
          <div className="px-6 flex flex-col gap-4">
            <FormikInput name="code" label="Unit Name" placeholder="Enter name" />

            <FormikSelect size="xs" name="unitType" label="Unit Type" placeholder="Select unit type" options={createOptions(EUnitType)} />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default UnitDefinitionCard;