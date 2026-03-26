"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import Modal from "@/components/common/modal/form-modal";
import { singleColumnTable } from "@/consts/table-columns";
import FormikInput from "@/components/ui/formik/formik-input";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { ISingleDataResponse } from "@/types/api/stock-management";
import { sizeValidationSchema } from "@/validations/stock-management/size-definiton-card";
import { createNewSize, getAllSizesWithPagination, PAGE_SIZE } from "@/services/stock-management/size-definition-card";

const SizeDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [sizes, setSizes] = React.useState<IStockItem[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchSizes = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizesWithPagination(page, currentFilters);
        setSizes(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchSizes(pageNumber, filters);
  }, [fetchSizes, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: ISingleDataResponse) => {
    const result = await createNewSize(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchSizes(0, filters);
    }
  };

  return (
    <>
      <DataGrid<IStockItem>
        data={sizes}
        rowKeyField="id"
        loading={loading}
        columns={singleColumnTable}
        onAddClick={() => setOpenModal(true)}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />

      <Modal
        open={openModal}
        setOpenModal={setOpenModal}
        title="Yeni ölçü yarat"
        onSubmit={handleSubmit}
        initialValues={{ name: "" }}
        validationSchema={sizeValidationSchema}
      >
        {() => (
          <div className="px-6 space-y-4">
            <FormikInput
              name="name"
              label="Ölçü adı"
              placeholder="Adı daxil edin"
            />
          </div>
        )}
      </Modal>
    </>
  );
};

export default SizeDefinitionCard;
