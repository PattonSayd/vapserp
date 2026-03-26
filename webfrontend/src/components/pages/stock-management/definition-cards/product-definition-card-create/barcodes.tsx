"use client";
import { toast } from "react-toastify";
import { SquareArrowOutUpRight } from "lucide-react";
import DataGrid from "@/components/common/data-grid";
import { EBarcodeType } from "@/enums/barcode-types";
import { singleColumnTable } from "@/consts/table-columns";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import GenericModal from "@/components/common/modal/generic-modal";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import createOptions, { unitOptions } from "@/utils/create-options";
import React, { useState, useEffect, useMemo, useCallback } from "react";
import { getAllBarcodes } from "@/services/stock-management/barcode-definition-card";
import { ICreateBarcodePropsForStock, ISelectedBarcodes } from "@/types/api/stock-management/product-definition-card";
import { getAllSizesWithPagination, PAGE_SIZE as SIZE_PAGE_SIZE } from "@/services/stock-management/size-definition-card";
import { getAllColorsWithPagination, PAGE_SIZE as COLOR_PAGE_SIZE } from "@/services/stock-management/color-definition-card";
import { barcodeCreateInitialValuesForStock, barcodeCreateValidationSchemaForStock } from "@/validations/stock-management/product-definition-card";



const getSingleValue = (val: string | string[]) => {
  if (Array.isArray(val)) {
    return val[0] || "";
  }
  return val || "";
};

const Barcodes = ({ selectedBarcodes, selectedUnits, setSelectedBarcodes, setFieldValue }: ICreateBarcodePropsForStock) => {
  const SELECTED_BARCODES_PAGE_SIZE = 5;
  const [openModal, setOpenModal] = useState(false);
  const [openSizeModal, setOpenSizeModal] = useState(false);
  const [openColorModal, setOpenColorModal] = useState(false);

  const [selectedSizeId, setSelectedSizeId] = useState<string>("");
  const [selectedColorId, setSelectedColorId] = useState<string>("");

  const [selectedBarcodesPage, setSelectedBarcodesPage] = useState(0);

  const [sizesData, setSizesData] = useState<IStockItem[]>([]);
  const [sizesLoading, setSizesLoading] = useState(false);
  const [sizeFilters, setSizeFilters] = useState<IFilter[]>([]);
  const [sizePageNumber, setSizePageNumber] = useState(0);
  const [sizeTotalElements, setSizeTotalElements] = useState(0);

  const [colorsData, setColorsData] = useState<IStockItem[]>([]);
  const [colorsLoading, setColorsLoading] = useState(false);
  const [colorFilters, setColorFilters] = useState<IFilter[]>([]);
  const [colorPageNumber, setColorPageNumber] = useState(0);
  const [colorTotalElements, setColorTotalElements] = useState(0);

  const fetchSizes = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setSizesLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizesWithPagination(page, currentFilters);
        setSizesData(content);
        setSizeTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setSizesLoading(false);
      }
    },
    []
  );

  const fetchColors = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setColorsLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorsWithPagination(page, currentFilters);
        setColorsData(content);
        setColorTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setColorsLoading(false);
      }
    },
    []
  );

  const handleColorFilterChange = useCallback((newFilters: IFilter[]) => {
    setColorFilters(newFilters);
    setColorPageNumber(0);
  }, []);

  const handleSizeFilterChange = useCallback((newFilters: IFilter[]) => {
    setSizeFilters(newFilters);
    setSizePageNumber(0);
  }, []);


  useEffect(() => {
    if (!openColorModal) return;
    fetchColors(colorPageNumber, colorFilters);
  }, [fetchColors, colorPageNumber, colorFilters, openColorModal]);

  useEffect(() => {
    if (!openSizeModal) return;
    fetchSizes(sizePageNumber, sizeFilters);
  }, [fetchSizes, sizePageNumber, sizeFilters, openSizeModal]);

  const syncSelectedBarcodes = useCallback(() => {
    const maxPage = Math.max(Math.ceil(selectedBarcodes.length / SELECTED_BARCODES_PAGE_SIZE) - 1, 0);
    if (selectedBarcodesPage > maxPage) {
      setSelectedBarcodesPage(maxPage);
    }

    const data = selectedBarcodes.map((barcode) => ({      
      barcode: barcode.name,
      unitId: barcode.unitId,
      colorId: barcode.colorId,
      sizeId: barcode.sizeId,
      barcodeType: EBarcodeType[barcode.barcodeType as keyof typeof EBarcodeType],
    }));
    setFieldValue("barcodes", data);
  }, [selectedBarcodes, selectedBarcodesPage, setFieldValue]);

  useEffect(() => {
    syncSelectedBarcodes();
  }, [syncSelectedBarcodes]);

  useEffect(() => {
    if (selectedColorId) {
      if (setFieldValue) {
        setFieldValue("colorId", selectedColorId);
      }
  }
  }, [selectedColorId,setFieldValue]);

  useEffect(() => {
    if (selectedSizeId) {
      if (setFieldValue) {
        setFieldValue("sizeId", selectedSizeId);
      }
    }
  }, [selectedSizeId,setFieldValue]);

  const selectedBarcodesPageData = useMemo(() => {
    const start = selectedBarcodesPage * SELECTED_BARCODES_PAGE_SIZE;
    return selectedBarcodes.slice(start, start + SELECTED_BARCODES_PAGE_SIZE);
  }, [selectedBarcodes, selectedBarcodesPage]);

  return (
    <div>
      <DataGrid<ISelectedBarcodes>
        rowKeyField="name"
        loading={false}
        maxHeight="300px"
        data={selectedBarcodesPageData}
        onAddClick={() => setOpenModal(true)}
        columns={[
          { key: "name", title: "Barcode" },
          { key: "barcodeType", title: "Type" },
          { key: "unitName", title: "Unit" },
          { key: "colorName", title: "Color" },
          { key: "sizeName", title: "Size" },
        ]}
        page={selectedBarcodesPage}
        setPage={setSelectedBarcodesPage}
        totalElements={selectedBarcodes.length}
        pageSize={SELECTED_BARCODES_PAGE_SIZE}
        isColumnSearchEnabled
      />

      <FormModal
        onSubmit={async(values,{resetForm}) => {
          const data = {
            ...values,
            id: values.barcodeType,
            barcodeType: values.barcodeType,
            colorId: selectedColorId,
            sizeId: selectedSizeId,
            colorName: colorsData?.find((c) => c.id === selectedColorId)?.name || "",
            sizeName: sizesData?.find((s) => s.id === selectedSizeId)?.name || "",
            unitName: selectedUnits?.find((u) => u.id === values.unitId)?.code || "",
          };

          const isUnique = !selectedBarcodes.some((b) => b.name === data.name);
          const barcodesData = await getAllBarcodes(0, [{ column: "barcode", value: data.name, operator: "EQUAL" }]);
          
          if (isUnique && barcodesData?.length === 0) {
            const updated = [...selectedBarcodes, data];
            setSelectedBarcodes(updated);
            resetForm()
            setSelectedColorId("");
            setSelectedSizeId("");
            setOpenModal(false);
          }else {
            toast.error("This barcode is already added.");
          }

        }}
        open={openModal}
        title="Add barcode"
        setOpenModal={setOpenModal}
        initialValues={barcodeCreateInitialValuesForStock}
        validationSchema={barcodeCreateValidationSchemaForStock}
      >
        {() => {
          const sizeName = sizesData?.find((s) => s.id === selectedSizeId)?.name || "";
          const colorName = colorsData?.find((c) => c.id === selectedColorId)?.name || "";

          return (
            <div className="flex flex-col gap-4 px-6">
              <FormikInput name="name" label="Barcode" placeholder="Enter barcode" />
              <FormikSelect size="xs" name="barcodeType" label="Barcode Type" options={createOptions(EBarcodeType)} />
              <FormikSelect size="xs" name="unitId" label="Unit" options={unitOptions(selectedUnits)} />

              {/* color */}
              <FormikInput readonly name="colorId" className="!w-full" label="Color" placeholder="Select Color" value={colorName} endIcon={
                <SquareArrowOutUpRight
                  onClick={() => setOpenColorModal(true)}
                  size={14}
                />
              }/>

              {/* size */}
              <FormikInput readonly name="sizeId" className="!w-full" label="Size" placeholder="Select Size" value={sizeName} endIcon={
                <SquareArrowOutUpRight
                  onClick={() => setOpenSizeModal(true)}
                  size={14}
                />
              }/>

              {/* Color Modal */}
              <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Color" open={openColorModal} setOpenModal={setOpenColorModal}>
                <DataGrid
                  data={colorsData}
                  maxHeight="400px"
                  selectDisabled={false}
                  loading={colorsLoading}
                  columns={singleColumnTable}
                  disabledActions={{ add: true }}
                  selectedItems={selectedColorId}
                  page={colorPageNumber}
                  setPage={setColorPageNumber}
                  totalElements={colorTotalElements}
                  pageSize={COLOR_PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handleColorFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setSelectedColorId(selectedId);
                    setOpenColorModal(false);
                  }}
                />
              </GenericModal>

              {/* Size Modal */}
              <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Size" open={openSizeModal} setOpenModal={setOpenSizeModal}>
                <DataGrid
                  selectDisabled={false}
                  data={sizesData}
                  maxHeight="400px"
                  loading={sizesLoading}
                  columns={singleColumnTable}
                  selectedItems={selectedSizeId}
                  disabledActions={{ add: true }}
                  page={sizePageNumber}
                  setPage={setSizePageNumber}
                  totalElements={sizeTotalElements}
                  pageSize={SIZE_PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handleSizeFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setSelectedSizeId(selectedId);
                    setOpenSizeModal(false);
                  }}
                />
              </GenericModal>
            </div>
          );
        }}
      </FormModal>
    </div>
  );
};

export default Barcodes;
