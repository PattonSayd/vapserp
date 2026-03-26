"use client";

import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useState, useCallback, useEffect } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { categoryValidationSchema } from "@/validations/stock-management/category-definition-card";
import { getAllCategoriesWithPagination, PAGE_SIZE, createNewCategory } from "@/services/stock-management/category-definition-card";


const CategoryDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);

  const [categories, setCategories] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchCategories = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllCategoriesWithPagination(page, currentFilters);
        setCategories(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    fetchCategories(pageNumber, filters);
  }, [fetchCategories, pageNumber, filters]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewCategory(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchCategories(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={categories}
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
        onSubmit={handleSubmit}
        setOpenModal={setOpenModal}
        title="Yeni kateqoriya yarat"
        initialValues={{ name: "" }}
        validationSchema={categoryValidationSchema}
      >
        {() => (
          <div className="px-6">
            <FormikInput
              name="name"
              label="Category Name"
              placeholder="Enter name"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default CategoryDefinitionCard;