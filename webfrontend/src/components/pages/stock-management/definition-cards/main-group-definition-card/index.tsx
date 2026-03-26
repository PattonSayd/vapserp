"use client";

import DataGrid from "@/components/common/data-grid";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useCallback, useEffect, useState } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { mainGroupValidationSchema } from "@/validations/stock-management/main-group-definition-card";
import { PAGE_SIZE, createNewMainGroup, getAllMainGroupsWithPagination } from "@/services/stock-management/main-group-definition-card";



const MainGroupDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);
  const [mainGroups, setMainGroups] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchMainGroups = useCallback(async (page: number, appliedFilters: IFilter[]) => {
    setLoading(true);
    try {
      const { content, page: pageMeta } = await getAllMainGroupsWithPagination(page, appliedFilters);
      setMainGroups(content);
      setTotalElements(pageMeta?.totalElements || 0);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchMainGroups(pageNumber, filters);
  }, [fetchMainGroups, pageNumber, filters]);

  const handleFilterChange = useCallback((nextFilters: IFilter[]) => {
    setFilters(nextFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: { name: string }) => {
    const result = await createNewMainGroup(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchMainGroups(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={mainGroups}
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
        title="Create Main Group"
        onSubmit={handleSubmit}
        initialValues={{ name: "" }}
        validationSchema={mainGroupValidationSchema}
      >
        {() => (
          <div className="px-6">
            <FormikInput
              name="name"
              label="Main Group Name"
              placeholder="Enter name"
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default MainGroupDefinitionCard;
