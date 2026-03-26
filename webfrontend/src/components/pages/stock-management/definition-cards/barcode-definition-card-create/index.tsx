"use client";
import { Formik, Form } from "formik";
import StockIdWatcher from "./stock-id-watcher";
import createOptions from "@/utils/create-options";
import DataGrid from "@/components/common/data-grid";
import { EBarcodeType } from "@/enums/barcode-types";
import { SquareArrowOutUpRight } from "lucide-react";
import FormikInput from "@/components/ui/formik/formik-input";
import React, { useCallback, useEffect, useState } from "react";
import StockTable from "@/components/common/tables/stock-table";
import GenericModal from "@/components/common/modal/generic-modal";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import ProductNameWatcher from "./product-name-watcher";
import { colorTableColumns, stockUnitTableColumns } from "@/consts/table-columns";
import { createNewBarcode } from "@/services/stock-management/barcode-definition-card";
import { getAllSizesWithPagination } from "@/services/stock-management/size-definition-card";
import { getAllColorsWithPagination } from "@/services/stock-management/color-definition-card";
import { getAllStockUnitsWithPagination, PAGE_SIZE } from "@/services/stock-management/unit-definition-card";
import { barcodeInitialValues, barcodeValidationSchema } from "@/validations/stock-management/barcode-definition-card";
import IBarcodereateValues, { IBarcodeDefinitionCardCreateProps } from "@/types/api/stock-management/barcode-definition-card-create";


const getSingleValue = (val: string | string[]) => {
  if (Array.isArray(val)) {
    return val[0] || "";
  }
  return val || "";
};

const BarcodeDefinitionCardCreate: React.FC<IBarcodeDefinitionCardCreateProps> = ({ open, setOpenModal, refetchBarcode }) => {
  const [openSizeModal, setOpenSizeModal] = useState(false);
  const [openUnitModal, setOpenUnitModal] = useState(false);
  const [openColorModal, setOpenColorModal] = useState(false);
  const [openProductModal, setOpenProductModal] = useState(false);

  const [selectedProductName, setSelectedProductName] = useState("");

  const [unitData, setUnitData] = useState<IStockItem[]>([]);
  const [unitLoading, setUnitLoading] = useState(false);
  const [unitFilters, setUnitFilters] = useState<IFilter[]>([]);
  const [unitBaseFilter, setUnitBaseFilter] = useState<IFilter | null>(null);
  const [unitPageNumber, setUnitPageNumber] = useState(0);
  const [unitTotalElements, setUnitTotalElements] = useState(0);

  const [colorsData, setColorsData] = useState<IStockItem[]>([]);
  const [colorsLoading, setColorsLoading] = useState(false);
  const [colorFilters, setColorFilters] = useState<IFilter[]>([]);
  const [colorPageNumber, setColorPageNumber] = useState(0);
  const [colorTotalElements, setColorTotalElements] = useState(0);

  const [sizesData, setSizesData] = useState<IStockItem[]>([]);
  const [sizesLoading, setSizesLoading] = useState(false);
  const [sizeFilters, setSizeFilters] = useState<IFilter[]>([]);
  const [sizePageNumber, setSizePageNumber] = useState(0);
  const [sizeTotalElements, setSizeTotalElements] = useState(0);

  const fetchUnits = useCallback(
    async (page: number, filters: IFilter[]) => {
      setUnitLoading(true);
      try {
        const { content, page: pageMeta } = await getAllStockUnitsWithPagination(page, filters);
        setUnitData(content);
        setUnitTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setUnitLoading(false);
      }
    },
    []
  );

  const fetchColors = useCallback(
    async (page: number, filters: IFilter[]) => {
      setColorsLoading(true);
      try {
        const { content, page: pageMeta } = await getAllColorsWithPagination(page, filters);
        setColorsData(content);
        setColorTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setColorsLoading(false);
      }
    },
    []
  );

  const fetchSizes = useCallback(
    async (page: number, filters: IFilter[]) => {
      setSizesLoading(true);
      try {
        const { content, page: pageMeta } = await getAllSizesWithPagination(page, filters);
        setSizesData(content);
        setSizeTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setSizesLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    if (!openUnitModal) return;
    const combinedFilters = [
      ...(unitBaseFilter ? [unitBaseFilter] : []),
      ...unitFilters,
    ];
    fetchUnits(unitPageNumber, combinedFilters);
  }, [fetchUnits, unitPageNumber, unitFilters, unitBaseFilter, openUnitModal]);

  useEffect(() => {
    if (!openColorModal) return;
    fetchColors(colorPageNumber, colorFilters);
  }, [fetchColors, colorPageNumber, colorFilters, openColorModal]);

  useEffect(() => {
    if (!openSizeModal) return;
    fetchSizes(sizePageNumber, sizeFilters);
  }, [fetchSizes, sizePageNumber, sizeFilters, openSizeModal]);

  useEffect(() => {
    if (openUnitModal) setUnitPageNumber(0);
  }, [openUnitModal]);

  useEffect(() => {
    if (openColorModal) setColorPageNumber(0);
  }, [openColorModal]);

  useEffect(() => {
    if (openSizeModal) setSizePageNumber(0);
  }, [openSizeModal]);



  const handleUnitFilterChange = useCallback((newFilters: IFilter[]) => {
    setUnitFilters(newFilters);
    setUnitPageNumber(0);
  }, []);

  const handleUnitBaseFilterChange = useCallback((filter: IFilter | null) => {
    setUnitBaseFilter(filter);
    setUnitPageNumber(0);
  }, []);

  const handleColorFilterChange = useCallback((newFilters: IFilter[]) => {
    setColorFilters(newFilters);
    setColorPageNumber(0);
  }, []);

  const handleSizeFilterChange = useCallback((newFilters: IFilter[]) => {
    setSizeFilters(newFilters);
    setSizePageNumber(0);
  }, []);

  const handleSubmit = async (values: IBarcodereateValues, {resetForm}: {resetForm: () => void}) => {
    const barcodeData:IBarcodereateValues = { ...values };
    barcodeData.barcodeType = EBarcodeType[barcodeData.barcodeType as keyof typeof EBarcodeType];

    const result = await createNewBarcode(barcodeData);
    if (result.success) {
      refetchBarcode();
      setOpenModal(false);
      resetForm();
    }
  };

  return (
    <Formik
      onSubmit={handleSubmit}
      initialValues={barcodeInitialValues}
      validationSchema={barcodeValidationSchema}
    >
      {({ setFieldValue, values, errors, touched }) => {
        const sizeName = sizesData.find((s) => s.id === values.sizeId)?.name || "";
        const unitCode = unitData.find((u) => u.unitId === values.unitId)?.unitCode || "";
        const colorName = colorsData.find((c) => c.id === values.colorId)?.name || "";

        return (
          <Form>
            <StockIdWatcher setUnitBaseFilter={handleUnitBaseFilterChange} />
            <ProductNameWatcher setProductName={setSelectedProductName} />

            <GenericModal title="Barcode yarat" open={open} setOpenModal={setOpenModal} onClick={() => handleSubmit}>
              <div className="grid grid-cols-1 gap-3">
                <FormikInput name="barcode" label="Barcode" placeholder="Enter barcode" />
                <FormikAutocompleteCreate
                  size="xs"
                  label="Type"
                  labelKey="label"
                  valueKey="value"
                  name="barcodeType"
                  placeholder="Select Type"
                  isCreateButtonVisible={false}
                  options={createOptions(EBarcodeType)}
                />

                {/* Product */}
                <div className={`flex gap-2 ${errors.stockId && touched.stockId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="stockId" className="!w-full" label="Product" placeholder="Select product" value={selectedProductName} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => setOpenProductModal(true)}
                      size={14}
                    />
                  }/>
                </div>

                {/* Unit */}
                <div className={`flex gap-2 ${errors.unitId && touched.unitId ? "items-center" : "items-end"}`}>
                  <FormikInput readonly name="unitId" label="Unit" className="!w-full" placeholder="Select unit" value={unitCode as string} endIcon={
                    <SquareArrowOutUpRight
                      onClick={() => values.stockId && setOpenUnitModal(true)}
                      className={!values.stockId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
                      size={14}
                    />
                  }/>
                </div>

                {/* Color */}
                <FormikInput readonly name="colorId" label="Color" className="!w-full" placeholder="Select color" value={colorName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenColorModal(true)}
                    size={14}
                  />
                }/>

                {/* Size */}
                <FormikInput readonly name="sizeId" label="Size" className="!w-full" placeholder="Select size" value={sizeName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenSizeModal(true)}
                    size={14}
                  />
                }/>
              </div>

              {/* Modals */}
              <GenericModal
                closeOnOverlayClick={false}
                disableSaveBtn
                size="lg"
                classes="!bg-black/10"
                title="Select Product"
                open={openProductModal}
                setOpenModal={setOpenProductModal}
              >
                <StockTable
                  maxHeight="400px"
                  selectDisabled={false}
                  disabledActions={{ add: true }}
                  selectedItems={values.stockId}
                  setSelectedItems={(val) => {
                    const resolvedValue =
                      typeof val === "function" ? val(values.stockId || "") : (val as string | string[]);
                    const selectedId = getSingleValue(resolvedValue);
                    if (!selectedId) return;
                    setFieldValue("stockId", selectedId);
                    setFieldValue("unitId", "");
                    setSelectedProductName("");
                    setOpenProductModal(false);
                  }}
                />
              </GenericModal>

              <GenericModal
                closeOnOverlayClick={false}
                disableSaveBtn
                size="lg"
                classes="!bg-black/10"
                title="Select Unit"
                open={openUnitModal}
                setOpenModal={setOpenUnitModal}
              >
                <DataGrid
                  data={unitData}
                  maxHeight="400px"
                  loading={unitLoading}
                  columns={stockUnitTableColumns}
                  rowKeyField="unitId"
                  selectDisabled={false}
                  selectedItems={values.unitId}
                  page={unitPageNumber}
                  setPage={setUnitPageNumber}
                  totalElements={unitTotalElements}
                  pageSize={PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handleUnitFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("unitId", selectedId);
                    setOpenUnitModal(false);
                  }}
                />
              </GenericModal>

              <GenericModal
                closeOnOverlayClick={false}
                disableSaveBtn
                size="lg"
                classes="!bg-black/10"
                title="Select Color"
                open={openColorModal}
                setOpenModal={setOpenColorModal}
              >
                <DataGrid
                  data={colorsData}
                  maxHeight="400px"
                  loading={colorsLoading}
                  columns={colorTableColumns}
                  selectDisabled={false}
                  selectedItems={values.colorId}
                  page={colorPageNumber}
                  setPage={setColorPageNumber}
                  totalElements={colorTotalElements}
                  pageSize={PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handleColorFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("colorId", selectedId);
                    setOpenColorModal(false);
                  }}
                />
              </GenericModal>

              <GenericModal
                closeOnOverlayClick={false}
                disableSaveBtn
                size="lg"
                classes="!bg-black/10"
                title="Select Size"
                open={openSizeModal}
                setOpenModal={setOpenSizeModal}
              >
                <DataGrid
                  data={sizesData}
                  maxHeight="400px"
                  loading={sizesLoading}
                  columns={colorTableColumns}
                  selectDisabled={false}
                  selectedItems={values.sizeId}
                  page={sizePageNumber}
                  setPage={setSizePageNumber}
                  totalElements={sizeTotalElements}
                  pageSize={PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handleSizeFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("sizeId", selectedId);
                    setOpenSizeModal(false);
                  }}
                />
              </GenericModal>
            </GenericModal>
          </Form>
        );
      }}
    </Formik>
  );
};

export default BarcodeDefinitionCardCreate;
