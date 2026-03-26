"use client";
import DataGrid from "@/components/common/data-grid";
import FormModal from "@/components/common/modal/form-modal";
import { subGroupTableColumns } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useState, useEffect, useCallback } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { ISubGroupForm } from "@/types/api/stock-management/sub-group-definition-card";
import { getAllMainGroups } from "@/services/stock-management/main-group-definition-card";
import { subGroupValidationSchema } from "@/validations/stock-management/sub-group-definition-card";
import { PAGE_SIZE, getAllSubGroupsWithPagination, createNewSubGroup } from "@/services/stock-management/sub-group-definition-card";


const SubGroupDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = useState(false);
  const [mainGroups, setMainGroups] = useState<{ id: string; name: string }[]>(
    []
  );

  const [subGroups, setSubGroups] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchSubGroups = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSubGroupsWithPagination(page, currentFilters);
        setSubGroups(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    getAllMainGroups().then(setMainGroups);
  }, []);

  useEffect(() => {
    fetchSubGroups(pageNumber, filters);
  }, [fetchSubGroups, pageNumber, filters]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: ISubGroupForm) => {
    const result = await createNewSubGroup(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchSubGroups(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={subGroups}
        rowKeyField="id"
        loading={loading}
        columns={subGroupTableColumns}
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
        title="Create Sub Group"
        onSubmit={handleSubmit}
        initialValues={{ name: "", mainGroupId: "" }}
        validationSchema={subGroupValidationSchema}
      >
        {({ values }) => (
          <div className="px-6 py-4 space-y-4">
            <FormikAutocompleteCreate
              size="xs"
              valueKey="id"
              labelKey="name"
              name="mainGroupId"
              options={mainGroups}
              label="Select Main Group"
              placeholder="Choose main group"
              maxHeight="150px"
            />
            <FormikInput
              name="name"
              label="Sub Group Name"
              placeholder="Enter sub group name"
              disabled={!values.mainGroupId}
            />
          </div>
        )}
      </FormModal>
    </>
  );
};

export default SubGroupDefinitionCard;
