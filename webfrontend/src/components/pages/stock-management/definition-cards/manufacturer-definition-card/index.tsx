"use client";

import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useState, useCallback, useEffect } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { manufacturerValidationSchema } from "@/validations/stock-management/manufacturer-definition-card";
import { PAGE_SIZE, getAllManufacturersWithPagination, createNewManufacturer } from "@/services/stock-management/manufacturer-definition-card";

const ManufacturerDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);

  const [manufacturers, setManufacturers] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchManufacturers = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllManufacturersWithPagination(page, currentFilters);
        setManufacturers(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    fetchManufacturers(pageNumber, filters);
  }, [fetchManufacturers, pageNumber, filters]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewManufacturer(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchManufacturers(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={manufacturers}
        rowKeyField="id"
        loading={loading}
        columns={singleColumnTable}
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
        setOpenModal={setOpenModal}
        title="Create Manufacturer"
        onSubmit={handleSubmit}
        initialValues={{ name: "" }}
        validationSchema={manufacturerValidationSchema}
      >
        {() => (
          <div className="px-6">
            <FormikInput
              name="name"
              label="Manufacturer Name"
              placeholder="Enter name"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default ManufacturerDefinitionCard;