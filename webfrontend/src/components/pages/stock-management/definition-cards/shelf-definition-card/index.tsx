"use client";

import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useState, useCallback, useEffect } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IShelfDefinitionCard } from "@/types/api/stock-management/shelf-definition-card";
import { shelfInitialValues, shelfValidationSchema } from "@/validations/stock-management/shelf-definition-card";
import { PAGE_SIZE, createNewShelf, getAllShelvesWithPagination } from "@/services/stock-management/shelf-definition-card";

const ShelfDefinition: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);

  const [shelves, setShelves] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchShelves = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllShelvesWithPagination(page, currentFilters);
        setShelves(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    fetchShelves(pageNumber, filters);
  }, [fetchShelves, pageNumber, filters]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: IShelfDefinitionCard) => {
    const result = await createNewShelf(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchShelves(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={shelves}
        rowKeyField="shelfId"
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
        title="Create New Shelf"
        setOpenModal={setOpenModal}
        initialValues={shelfInitialValues}
        validationSchema={shelfValidationSchema}
      >
        {() => (
          <div className="px-6 py-2 flex flex-col gap-4">
            <FormikInput
              name="name"
              label="Shelf Name"
              placeholder="Enter name"
            />
            <FormikInput
              name="description"
              label="Description"
              placeholder="Enter description"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default ShelfDefinition;