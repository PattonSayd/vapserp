"use client";
import React from "react";
import DataGrid from "@/components/common/data-grid";
import Modal from "@/components/common/modal/form-modal";
import { colorTableColumns } from "@/consts/table-columns";
import ColorPicker from "@/components/common/color-picker";
import FormikInput from "@/components/ui/formik/formik-input";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { IColor } from "@/types/api/stock-management/color-group-definition-card";
import { colorValidationSchema } from "@/validations/stock-management/color-definition-card";
import {createNewColor,getAllColorsWithPagination, PAGE_SIZE,} from "@/services/stock-management/color-definition-card";

const ColorDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [colors, setColors] = React.useState<IStockItem[]>([]);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchColors = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorsWithPagination( page,currentFilters);
        setColors(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    fetchColors(pageNumber, filters);
  }, [fetchColors, pageNumber, filters]);

  const handleSubmit = async (values: IColor) => {
    const result = await createNewColor(values);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchColors(0, filters);
    }
  };

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  return (
    <>
      <DataGrid<IStockItem>
        data={colors}
        rowKeyField="id"
        loading={loading}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        columns={colorTableColumns}
        onAddClick={() => setOpenModal(true)}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />

      <Modal open={openModal} setOpenModal={setOpenModal} title="Yeni rəng yarat"  onSubmit={handleSubmit}  initialValues={{ name: "", hexCode: "" }} validationSchema={colorValidationSchema} >
        {({ values, setFieldValue }) => (
          <div className="px-6 space-y-4">
            <div className="grid grid-cols-2 gap-2">
              <FormikInput  name="name" size="xs" label="Color Name"  placeholder="Enter name" />
              <FormikInput name="hexCode"  size="xs" label="Hex Code" placeholder="Enter hex code" />
            </div>

            <ColorPicker value={values.hexCode} onChange={(val) => setFieldValue?.("hexCode", val)} />
          </div>
        )}
      </Modal>
    </>
  );
};

export default ColorDefinitionCard;