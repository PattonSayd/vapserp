"use client";

import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import FormModal from "@/components/common/modal/form-modal";
import React, { useState, useCallback, useEffect } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { brandModelValidationSchema } from "@/validations/stock-management/brand-model-definition-card";
import { getAllBrandsWithPagination, PAGE_SIZE, createNewBrand } from "@/services/stock-management/brand-model-definition-card";


const BrandModelDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);

  const [brands, setBrands] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchBrands = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllBrandsWithPagination(page, currentFilters);
        setBrands(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    fetchBrands(pageNumber, filters);
  }, [fetchBrands, pageNumber, filters]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewBrand(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchBrands(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={brands}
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
        title="Create Brand"
        onSubmit={handleSubmit}
        initialValues={{ name: "" }}
        validationSchema={brandModelValidationSchema}
      >
        {() => (
          <div className="px-6">
            <FormikInput
              name="name"
              label="Brand Name"
              placeholder="Enter name"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default BrandModelDefinitionCard;
