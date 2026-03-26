import Button from "@/components/ui/button";
import DataGrid from "@/components/common/data-grid";
import { Formik, Form, useFormikContext } from "formik";
import { IStockItem } from "@/types/api/stock-management";
import FormikInput from "@/components/ui/formik/formik-input";
import StockTable from "@/components/common/tables/stock-table";
import { PAGE_SIZE } from "@/services/stock-management/currency";
import { IAppSettings } from "@/types/api/settings/app-settings";
import { getAppSettings } from "@/services/settings/app-settings";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import React, {useCallback, useEffect, useMemo, useRef, useState,} from "react";
import {  warehouseTableColumns, singleColumnTable} from "@/consts/table-columns";
import { getAllProjects } from "@/services/stock-management/project-definition-card";
import { FlattenedProduct } from "@/types/api/stock-management/product-definition-card";
import { getAllWarehouses } from "@/services/stock-management/warehouse-definition-card";
import { ChevronDown,  ChevronUp, Plus, SquareArrowOutUpRight, Save,} from "lucide-react";
import { getAllProducts, getProductById,} from "@/services/stock-management/product-definition-card";
import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";
import { getAllResponsibilityCenter } from "@/services/stock-management/responsibility-center-definition-card";
import {createTransferEntryWarehouseDocumentInmitialValidationSchema, createTransferEntryWarehouseDocumentInmitialValues,} from "@/validations/stock-management/documents/transfer-entry-warehouse-document";

type TransferEntryFormValues = Omit<
  typeof createTransferEntryWarehouseDocumentInmitialValues,
  "quantity" | "unitPrice"
> & {
  quantity: string | number;
  unitPrice: string | number;
};

const DEFAULT_DECIMAL_PLACES = 2;

const normalizeDecimalPlaces = (value?: number | null) => {
  if (
    typeof value === "number" &&
    Number.isFinite(value) &&
    value >= 0
  ) {
    return value;
  }
  return DEFAULT_DECIMAL_PLACES;
};

const formatNumericValue = (
  value: string | number | null | undefined,
  decimalPlaces: number
) => {
  if (value === "" || value === null || value === undefined) {
    return "";
  }
  const numericValue = Number(value);
  if (Number.isNaN(numericValue)) {
    return "";
  }
  return numericValue.toFixed(decimalPlaces);
};

const withDecimalFormatting = (
  values: TransferEntryFormValues,
  decimalPlaces: number
): TransferEntryFormValues => ({
  ...values,
  quantity: formatNumericValue(values.quantity, decimalPlaces),
  unitPrice: formatNumericValue(values.unitPrice, decimalPlaces),
});

// ========== AMOUNT SYNC EFFECT COMPONENT ==========
const AmountSyncEffect: React.FC<{ decimalPlaces: number }> = ({
  decimalPlaces,
}) => {
  const { values, setFieldValue } =
    useFormikContext<TransferEntryFormValues>();

  const lastModifiedField = React.useRef<
    "quantity" | "unitPrice" | "amount" | null
  >(null);
  const previousValues = React.useRef({ quantity: 0, unitPrice: 0, amount: 0 });

  React.useEffect(() => {
    const quantity = Number(values.quantity) || 0;
    const unitPrice = Number(values.unitPrice) || 0;
    const amount = Number(values.amount) || 0;

    const quantityChanged = previousValues.current.quantity !== quantity;
    const unitPriceChanged = previousValues.current.unitPrice !== unitPrice;
    const amountChanged = previousValues.current.amount !== amount;

    previousValues.current = { quantity, unitPrice, amount };

    if (quantityChanged) lastModifiedField.current = "quantity";
    else if (unitPriceChanged) lastModifiedField.current = "unitPrice";
    else if (amountChanged) lastModifiedField.current = "amount";

    const precisionStep = decimalPlaces > 0 ? Math.pow(10, -decimalPlaces) : 1;
    const EPS = precisionStep / 2;

    if (lastModifiedField.current === "amount") {
      if (quantity > 0) {
        const calcPrice = amount / quantity;
        if (Math.abs(calcPrice - unitPrice) > EPS) {
         
        setFieldValue("unitPrice", calcPrice);
        setFieldValue("netAmount", amount);

        }
      }
    } else if (
      lastModifiedField.current === "quantity" ||
      lastModifiedField.current === "unitPrice"
    ) {
      const calcAmount = quantity * unitPrice;
      if (Math.abs(calcAmount - amount) > EPS) {
   
        setFieldValue("amount", calcAmount);
        setFieldValue("netAmount", calcAmount);
      }
    }
  }, [
    decimalPlaces,
    setFieldValue,
    values.amount,
    values.quantity,
    values.unitPrice,
  ]);

  return null;
};

const DefaultCurrencyEffect: React.FC<{
  defaultCurrencyId?: string;
  defaultCurrencyName?: string;
  isEditMode: boolean;
  setSelectedCurrency?: (currency: string) => void;
}> = ({
  defaultCurrencyId,
  defaultCurrencyName,
  isEditMode,
  setSelectedCurrency,
}) => {
  const { values, setFieldValue } = useFormikContext<TransferEntryFormValues>();

  useEffect(() => {
    if (!defaultCurrencyId || isEditMode || values.currency) {
      return;
    }
    setFieldValue("currency", defaultCurrencyId);
    if (defaultCurrencyName) {
      setSelectedCurrency?.(defaultCurrencyName);
    }
  }, [
    defaultCurrencyId,
    defaultCurrencyName,
    isEditMode,
    setFieldValue,
    setSelectedCurrency,
    values.currency,
  ]);

  return null;
};

// ========== MAIN COMPONENT PROPS ==========
interface ISelectProductProps {
  warehouseId: string;
  projectId: string;
  responsibilityCenterId: string;
  handleSelectProduct: (
    payload: ISelectedProductForTransferEntry,
    mode?: "add" | "edit",
    id?: string
  ) => void;
  setSelectedProductId?: (id: string) => void;
  setSelectedUnitId?: (id: string) => void;
  setSelectedCurrency?: (currency: string) => void;
  editingProduct?: ISelectedProductForTransferEntry | null;
  onEditComplete?: () => void;
  mode?: "create" | "edit";
}

// ========== SELECT PRODUCT COMPONENT ==========
const SelectProduct: React.FC<ISelectProductProps> = ({
  warehouseId,
  projectId,
  responsibilityCenterId,
  handleSelectProduct,
  setSelectedProductId,
  setSelectedUnitId,
  setSelectedCurrency,
  editingProduct,
  onEditComplete,
}) => {
  // ========== LOCAL STATE ==========
  const [selectedProduct, setSelectedProduct] =
    useState<ISelectedProductForTransferEntry | null>(null);
  const [rowWarehouseId, setRowWarehouseId] = useState<string>(
    warehouseId || ""
  );
  const [rowProjectId, setRowProjectId] = useState<string>(projectId || "");
  const [rowResponsibilityCenterId, setRowResponsibilityCenterId] =
    useState<string>(responsibilityCenterId || "");

  // ========== MODAL STATES ==========
  const [openProductModal, setOpenProductModal] = useState(false);
  const [selectedProductIdLocal, setSelectedProductIdLocal] = useState<
    string | string[]
  >("");
  const [showSubMenus, setShowSubMenus] = useState<boolean>(false);
  const [openRowWarehouseModal, setOpenRowWarehouseModal] = useState(false);
  const [openRowProjectModal, setOpenRowProjectModal] = useState(false);
  const [openRowResponsibilityModal, setOpenRowResponsibilityModal] =
    useState(false);

  // ========== REFS ==========
  const formikRef = useRef(null);
  const searchDebounceTimer = useRef<number | null>(null);

  // ========== EDIT MODE ==========
  const isEditMode = !!editingProduct;

  // ========== APP SETTINGS / CURRENCY ==========
  const [appSettings, setAppSettings] = useState<IAppSettings | null>(null);
  const [currencyOptions, setCurrencyOptions] = useState<IStockItem[]>([]);
  const [currencySymbol, setCurrencySymbol] = useState<string>("");
  const decimalPlaces = useMemo(
    () => normalizeDecimalPlaces(appSettings?.decimalPlaces),
    [appSettings?.decimalPlaces]
  );
  const decimalStep = useMemo(() => {
    if (!Number.isFinite(decimalPlaces) || decimalPlaces <= 0) {
      return 1;
    }
    const precision = 1 / Math.pow(10, decimalPlaces);
    return Number(precision.toFixed(decimalPlaces));
  }, [decimalPlaces]);

  useEffect(() => {
    let isMounted = true;
    const loadSettings = async () => {
      try {
        const settings = await getAppSettings();
        if (!isMounted) return;
        setAppSettings(settings);
        const defaultCurrency = settings?.defaultCurrency;
        if (defaultCurrency?.id) {
          setCurrencyOptions((prev) => {
            const option: IStockItem = {
              id: defaultCurrency.id!,
              name: defaultCurrency.name || "",
              code:
                defaultCurrency.code ||
                defaultCurrency.name ||
                defaultCurrency.symbol ||
                "",
            };
            if (prev.some((item) => item.id === option.id)) {
              return prev;
            }
            return [option, ...prev];
          });
          setCurrencySymbol( defaultCurrency.symbol || "");
        }
      } catch (error) {
        console.error(error);
      }
    };
    loadSettings();
    return () => {
      isMounted = false;
    };
  }, []);

  useEffect(() => {
    if (!editingProduct?.currencyId || !editingProduct?.currency) {
      return;
    }
    setCurrencyOptions((prev) => {
      if (prev.some((item) => item.id === editingProduct.currencyId)) {
        return prev;
      }
      const option: IStockItem = {
        id: editingProduct.currencyId as string,
        name: String(editingProduct.currency),
        code:
          (editingProduct as { currencyCode?: string })?.currencyCode ||
          String(editingProduct.currency),
      };
      return [...prev, option];
    });
  }, [editingProduct]);

  useEffect(() => {
    if (!editingProduct) {
      return;
    }
    const symbol = (editingProduct as { currencySymbol?: string })?.currencySymbol;
    if (symbol) {
      setCurrencySymbol(symbol);
    }
  }, [editingProduct]);

  // ========== DATA FETCHING ==========

  const {
    data: productsData,
    setFilterState: setProductsFilters,
  } = useInfiniteFetch<FlattenedProduct>({
    fetcher: getAllProducts,
    pageSize: 150,
  });

  const {
    data: warehousesData,
    loading: warehouseLoading,
    fetchMore: fetchMoreWarehouses,
    setFilterState: setWarehousesFilters,
  } = useInfiniteFetch<IStockItem>({
    fetcher: getAllWarehouses,
    pageSize: PAGE_SIZE,
  });

  const {
    data: projectsData,
    loading: projectLoading,
    fetchMore: fetchMoreProjects,
    setFilterState: setProjectsFilters,
  } = useInfiniteFetch<IStockItem>({
    fetcher: getAllProjects,
    pageSize: PAGE_SIZE,
  });

  const {
    data: responsibilityCentersData,
    loading: responsibilityCenterLoading,
    fetchMore: fetchMoreResponsibilityCenters,
    setFilterState: setResponsibilityCentersFilters,
  } = useInfiniteFetch<IStockItem>({
    fetcher: getAllResponsibilityCenter,
    pageSize: PAGE_SIZE,
  });

  // ========== LOAD EDITING PRODUCT ==========
  useEffect(() => {
    if (editingProduct && formikRef.current) {
      // Load product data from API
      if (editingProduct.productId || editingProduct.id) {
        getProductById(editingProduct.productId || editingProduct.id).then(
          (data) => {
            setSelectedProduct(data);
          }
        );
      }

      // Set row-level data
      setRowWarehouseId(editingProduct.warehouseId || warehouseId || "");
      setRowProjectId(editingProduct.projectId || projectId || "");
      setRowResponsibilityCenterId(
        editingProduct.responsibilityCenterId || responsibilityCenterId || ""
      );

      // Show submenus in edit mode
      setShowSubMenus(true);
    } else {
      // Reset when not editing
      setSelectedProduct(null);
      setShowSubMenus(false);
    }
  }, [editingProduct, warehouseId, projectId, responsibilityCenterId]);

  // ========== CREATE INITIAL VALUES BASED ON EDIT MODE ==========
  // ========== CREATE INITIAL VALUES BASED ON EDIT MODE ==========

  const initialValues = useMemo<TransferEntryFormValues>(() => {
    if (editingProduct) {
      const editingValues: TransferEntryFormValues = {
        code: editingProduct.code || "",
        stock: editingProduct.productId || editingProduct.id || "",
        unit: editingProduct.stockUnitId || "",
        quantity: Number(editingProduct.quantity) || 0,
        unitPrice: Number(editingProduct.unitPrice) || 0,
        amount: Number(editingProduct.amount) || 0,
        netAmount:
          Number(editingProduct.netAmount ?? editingProduct.amount) || 0,
        currency: String(editingProduct.currencyId || ""),
        comment: editingProduct.comment || editingProduct.lineDescription || "",
        warehouseId: editingProduct.warehouseId || "",
        projectId: editingProduct.projectId || "",
        responsibilityCenterId: editingProduct.responsibilityCenterId || "",
      };
      return withDecimalFormatting(editingValues, decimalPlaces);
    }

    return withDecimalFormatting(
      { ...createTransferEntryWarehouseDocumentInmitialValues },
      decimalPlaces
    );
  }, [decimalPlaces, editingProduct]);

  // ========== SUBMIT HANDLER (ADD OR UPDATE) ==========
  const onSubmitRow = useCallback(
    (
      values: TransferEntryFormValues,
      { resetForm }: { resetForm: () => void }
    ) => {
      const warehouseName =
        warehousesData.find((w) => w.id === rowWarehouseId)?.name || "";
      const projectName =
        projectsData.find((p) => p.id === rowProjectId)?.name || "";
      const responsibilityCenterName =
        responsibilityCentersData.find(
          (r) => r.id === rowResponsibilityCenterId
        )?.name || "";

      const payload: ISelectedProductForTransferEntry = {
        id: selectedProduct?.id || "",
        productId: values.stock,
        code: values.code,
        name: selectedProduct?.name || "",
        stockUnitId: values.unit,
        stockUnitName:
          selectedProduct?.units?.find((u) => u.id === values.unit)?.unitCode ||
          "",
        quantity: Number(values.quantity) || 0,
        unitPrice: Number(values.unitPrice) || 0,
        amount: (Number(values.quantity) || 0) * (Number(values.unitPrice) || 0),
        subTotal: (Number(values.quantity) || 0) * (Number(values.unitPrice) || 0),
        netAmount: (Number(values.quantity) || 0) * (Number(values.unitPrice) || 0),
        comment: values.comment,
        lineDescription: values.comment,
        warehouseId: rowWarehouseId || warehouseId,
        warehouseName: warehouseName,
        toWarehouseId: rowWarehouseId || warehouseId,
        toWarehouseName: warehouseName,
        projectId: rowProjectId || projectId,
        projectName: projectName,
        responsibilityCenterId:
          rowResponsibilityCenterId || responsibilityCenterId,
        responsibilityCenterName: responsibilityCenterName,
        batchId: "",
        expenseId: "",
        serialNumbers: [],
        colors: [],
        sizes: [],
        units: selectedProduct?.units || [],
        ...(isEditMode && editingProduct
          ? {
              lineNumber: editingProduct.lineNumber,
              id: editingProduct.id,
            }
          : {}),
      };
      handleSelectProduct(payload, isEditMode ? "edit" : "add");

      // Reset only in add mode
      if (!isEditMode) {
        resetForm();
        setSelectedProduct(null);
        setRowWarehouseId(warehouseId || "");
        setRowProjectId(projectId || "");
        setRowResponsibilityCenterId(responsibilityCenterId || "");
      } else {
        // In edit mode, call complete callback
        onEditComplete?.();
      }
    },
    [
      handleSelectProduct,
      warehouseId,
      projectId,
      responsibilityCenterId,
      rowWarehouseId,
      rowProjectId,
      rowResponsibilityCenterId,
      warehousesData,
      projectsData,
      responsibilityCentersData,
      isEditMode,
      editingProduct,
      onEditComplete,
      selectedProduct,
    ]
  );

  // ========== PRODUCT SELECTION FROM AUTOCOMPLETE ==========
  const onProductSelect = useCallback(
    async (
      item: FlattenedProduct,
      setFieldValue: (field: string, value: unknown) => void
    ) => {
      setFieldValue("stock", item.id);

      try {
        const data = await getProductById(String(item.id));
        setSelectedProduct(data);

        // Set product code
        const productCode = item?.code ?? data?.code ?? "";
        if (productCode) setFieldValue("code", productCode);

        // Find and set main unit
        const mainUnit = data.units?.find((u) => u.mainUnit);

        setSelectedProductId?.(data.id);

        setSelectedUnitId?.(mainUnit ? mainUnit.id : "");
        setFieldValue("unit", mainUnit ? mainUnit.id : "");
      } catch (error) {
        console.error("Failed to load product:", error);
        setSelectedProduct(null);
      }
    },
    [setSelectedProductId, setSelectedUnitId]
  );

  // ========== OPEN PRODUCT MODAL ==========
  const handleOpenProductModal = useCallback(() => {
    setSelectedProductIdLocal("");
    setOpenProductModal(true);
  }, []);

  // ========== PRODUCT SELECTION FROM GRID ==========
  const handleGridSelect = useCallback(
    (
      val: string | string[],
      setFieldValue: (field: string, value: unknown) => void
    ) => {
      setSelectedProductIdLocal(val as string);
      const item = (productsData || []).find((p) => p.id === (val as string));
      if (item) {
        setFieldValue("stock", item.id);

        const productCode = item?.code ?? "";
        if (productCode) setFieldValue("code", productCode);

        onProductSelect(item, setFieldValue);
        setOpenProductModal(false);
        setSelectedProductIdLocal("");
      }
    },
    [productsData, onProductSelect]
  );

  // ========== SEARCH DEBOUNCE ==========
  const handleSearchChange = useCallback(
    (value: string) => {
      if (searchDebounceTimer.current) {
        window.clearTimeout(searchDebounceTimer.current);
      }
      searchDebounceTimer.current = window.setTimeout(() => {
        setProductsFilters([{ column: "name", value, operator: "LIKE" }]);
      }, 250);
    },
    [setProductsFilters]
  );


  // ========== DISPLAY NAMES ==========
  const rowWarehouseName =
    warehousesData.find((w) => w.id === rowWarehouseId)?.name || "";
  const rowProjectName =
    projectsData.find((p) => p.id === rowProjectId)?.name || "";
  const rowResponsibilityCenterName =
    responsibilityCentersData.find((r) => r.id === rowResponsibilityCenterId)
      ?.name || "";

  // ========== SYNC ROW-LEVEL IDS (ONLY IN ADD MODE) ==========
  useEffect(() => {
    if (!isEditMode) setRowWarehouseId(warehouseId || "");
  }, [warehouseId, isEditMode]);

  useEffect(() => {
    if (!isEditMode) setRowProjectId(projectId || "");
  }, [projectId, isEditMode]);

  useEffect(() => {
    if (!isEditMode) setRowResponsibilityCenterId(responsibilityCenterId || "");
  }, [responsibilityCenterId, isEditMode]);

  // ========== PREVENT ENTER KEY SUBMISSION ==========
  const handleFormKeyDown = useCallback(
    (e: React.KeyboardEvent<HTMLFormElement>) => {
      if (e.key === "Enter") {
        const target = e.target as HTMLElement | null;
        const tagName = target?.tagName || "";
        if (tagName !== "TEXTAREA") {
          e.preventDefault();
        }
      }
    },
    []
  );

  return (
    <div className="paper bg-base-50">
      {/* ========== FORMIK FORM ========== */}
      <Formik<TransferEntryFormValues>
        innerRef={formikRef}
        onSubmit={onSubmitRow}
        initialValues={initialValues}
        validationSchema={
          createTransferEntryWarehouseDocumentInmitialValidationSchema
        }
        enableReinitialize={true}
      >
        {({ setFieldValue, errors, touched }) => {
          const hasStockError = Boolean(errors?.stock && touched?.stock);
          const actionWrapperClass = `flex gap-2  justify-end h-full  ${
            hasStockError ? "items-center" : "items-end"
          }`;
          return (
            <Form className="flex flex-col gap-3" onKeyDown={handleFormKeyDown}>
              {/* Amount Sync Effect */}
              <AmountSyncEffect decimalPlaces={decimalPlaces} />
              <DefaultCurrencyEffect
                defaultCurrencyId={appSettings?.defaultCurrency?.id}
                defaultCurrencyName={appSettings?.defaultCurrency?.name || ""}
                isEditMode={isEditMode}
                setSelectedCurrency={setSelectedCurrency}
              />

              {/* ========== MAIN ROW ========== */}
              <div className="flex justify-between gap-3 items-end">
                {/* Form Fields */}
                <div
                  className="grid gap-3 justify-baseline"
                  style={{
                    gridTemplateColumns:
                      "100px 2fr 1fr 120px 120px 120px 80px auto ",
                  }}
                >
                  {/* Product Code */}
                  <FormikAutocompleteCreate<FlattenedProduct>
                    size="xs"
                    valueKey="code"
                    name="code"
                    labelKey="code"
                    options={productsData || []}
                    label="Product Code"
                    disabled={!warehouseId || isEditMode}
                    placeholder="Select Product Code"
                    isCreateButtonVisible={false}
                    onChange={handleSearchChange}
                    onSelect={(item) => onProductSelect(item, setFieldValue)}
                    endIcon={
                      warehouseId &&
                      !isEditMode && (
                        <SquareArrowOutUpRight
                          size={14}
                          onClick={handleOpenProductModal}
                          aria-label="Open product selector"
                          className="cursor-pointer"
                        />
                      )
                    }
                  />

                  {/* Product Name */}
                  <FormikAutocompleteCreate<FlattenedProduct>
                    size="xs"
                    valueKey="id"
                    name="stock"
                    labelKey="name"
                    options={productsData || []}
                    label="Product"
                    disabled={!warehouseId || isEditMode}
                    placeholder="Select Product"
                    isCreateButtonVisible={false}
                    onChange={handleSearchChange}
                    onSelect={(item) => onProductSelect(item, setFieldValue)}
                    endIcon={
                      warehouseId &&
                      !isEditMode && (
                        <SquareArrowOutUpRight
                          size={14}
                          onClick={handleOpenProductModal}
                          aria-label="Open product selector"
                          className="cursor-pointer"
                        />
                      )
                    }
                  />

                  {/* Unit */}
                  <FormikAutocompleteCreate<IStockItem>
                    size="xs"
                    name="unit"
                    valueKey="id"
                    labelKey="unitCode"
                    label="Unit"
                    placeholder="Select Unit"
                    disabled={!selectedProduct}
                    isCreateButtonVisible={false}
                    options={selectedProduct?.units || []}
                    onSelect={(item) => {
                      const unitId = item.id as string;
                      setSelectedUnitId?.(unitId);
                      setFieldValue("unit", unitId);
                    }}
                  />
           
                  {/* Quantity */}
                  <FormikInput
                    type="number"
                    name="quantity"
                    label="Count"
                    step={decimalStep}
                    disabled={!selectedProduct}
                    formatDecimalPlaces={decimalPlaces}
                    formatOnChange
                    showOverflowValue
                  />

                  {/* Unit Price */}
                  <FormikInput
                    type="number"
                    name="unitPrice"
                    label="Price"
                    step={decimalStep}
                    disabled={!selectedProduct}
                    formatDecimalPlaces={decimalPlaces}
                    endIcon={
                      currencySymbol ? (
                        <span className="text-xs text-gray-500">
                          {currencySymbol}
                        </span>
                      ) : undefined
                    }
                    formatOnChange
                    showOverflowValue
                  />
       {/* Amount */}
                   <FormikInput
                     type="number"
                     name="amount"
                     label="Amount"
                     step={decimalStep}
                     disabled={!selectedProduct}
                     formatDecimalPlaces={decimalPlaces}
                     endIcon={
                       currencySymbol ? (
                         <span className="text-xs text-gray-500">
                           {currencySymbol}
                         </span>
                       ) : undefined
                     }
                    placeholder={Number(0).toFixed(decimalPlaces)}
                     formatOnChange
                     showOverflowValue
                   />

                  {/* Currency */}
                  <FormikAutocompleteCreate<IStockItem>
                    size="xs"
                    name="currency"
                    valueKey="id"
                    labelKey="code"
                    label="Currency"
                    placeholder="Select Currency"
                    options={currencyOptions}
                    disabled
                    isCreateButtonVisible={false}
                    onSelect={(item) => {
                      const label =
                        (item.code as string) ||
                        (item.name as string) ||
                        "";
                      setSelectedCurrency?.(label);
                      setFieldValue("currency", item.id);
                    }}
                  />
             <div className="flex gap-2  items-center  flex-1">
                  {/* Toggle Submenu Button */}
                  <div className={actionWrapperClass}>
                    <Button
                      type="button"
                      classes="!bg-white !text-black border-gray-300 border-1 "
                      startIcon={
                        showSubMenus ? (
                          <ChevronUp size={14} />
                        ) : (
                          <ChevronDown size={14} />
                        )
                      }
                      onClick={() => setShowSubMenus((s) => !s)}
                    />
                  </div>
{/* ========== ACTION BUTTONS ========== */}
                <div className={actionWrapperClass}>
                  {isEditMode && (
                    <Button
                      type="button"
                      onClick={onEditComplete}
                      classes="!bg-gray-100 !text-gray-700 border-1 border-gray-300 hover:!bg-gray-200"
                    >
                      Cancel
                    </Button>
                  )}
                  <Button type="submit" classes="whitespace-nowrap">
                    {isEditMode ? (
                      <>
                        <Save size={14} />
                        <span className="ml-1">Update</span>
                      </>
                    ) : (
                      <>
                        <Plus size={14} />
                        <span className="ml-1">Add Row</span>
                      </>
                    )}
                  </Button>
                </div>
           </div>
               
</div>                

              
              
              </div>

              {/* ========== SUBMENU (EXPANDABLE) ========== */}
              {showSubMenus && (
                <div
                  className="gap-3 grid items-start border-t-1 border-base-100 pt-4"
                  style={{ gridTemplateColumns: "100px 300px 1fr 1fr 1fr" }}
                >
                  {/* Net Amount (Read-only) */}
                  <FormikInput
                    type="number"
                    name="netAmount"
                    readonly
                    label="Net Amount"
                    placeholder={Number(0).toFixed(decimalPlaces)}
                    formatDecimalPlaces={decimalPlaces}
                  />

                  {/* Comment */}
                  <FormikInput
                    type="text"
                    name="comment"
                    label="Comment"
                    placeholder="Add a comment"
                  />

                  {/* Row-level Warehouse */}
                  <FormikInput
                    type="text"
                    name="rowWarehouse"
                    label="Warehouse"
                    placeholder="Select warehouse"
                    value={rowWarehouseName}
                    disabled
                    endIcon={
                      <SquareArrowOutUpRight
                        size={14}
                        onClick={() => setOpenRowWarehouseModal(true)}
                        aria-label="Open warehouse selector"
                        className="cursor-pointer"
                      />
                    }
                  />

                  {/* Row-level Project */}
                  <FormikInput
                    type="text"
                    name="rowProject"
                    label="Project"
                    placeholder="Select project"
                    value={rowProjectName}
                    disabled
                    endIcon={
                      <SquareArrowOutUpRight
                        size={14}
                        onClick={() => setOpenRowProjectModal(true)}
                        aria-label="Open project selector"
                        className="cursor-pointer"
                      />
                    }
                  />

                  {/* Row-level Responsibility Center */}
                  <FormikInput
                    type="text"
                    name="rowResponsibilityCenter"
                    label="Responsibility Center"
                    placeholder="Select responsibility center"
                    value={rowResponsibilityCenterName}
                    disabled
                    endIcon={
                      <SquareArrowOutUpRight
                        size={14}
                        onClick={() => setOpenRowResponsibilityModal(true)}
                        aria-label="Open responsibility center selector"
                        className="cursor-pointer"
                      />
                    }
                  />
                </div>
              )}

              {/* ========== PRODUCT SELECTOR MODAL ========== */}

              <StockTable
                withModal
                maxHeight="400px"
                modalOpen={openProductModal}
                setModalOpen={(open) => {
                  setOpenProductModal(open);
                  if (!open) setSelectedProductIdLocal("");
                }}
                selectDisabled={false}
                disabledActions={{ add: true }}
                selectedItems={selectedProductIdLocal}
                setSelectedItems={(val) => handleGridSelect(val as string, setFieldValue)}
                isColumnSearchEnabled={true}
              />

              {/* ========== ROW WAREHOUSE MODAL ========== */}
              <GenericModal
                size="lg"
                classes="!bg-black/10"
                title="Select Warehouse"
                open={openRowWarehouseModal}
                setOpenModal={setOpenRowWarehouseModal}
                disableSaveBtn
              >
                <DataGrid
                  maxHeight="400px"
                  data={warehousesData}
                  selectDisabled={false}
                  loading={warehouseLoading}
                  disabledActions={{ add: true }}
                  fetchMore={fetchMoreWarehouses}
                  columns={warehouseTableColumns}
                  selectedItems={rowWarehouseId}
                  setSelectedItems={(val) => {
                    setRowWarehouseId(val as string);
                    setOpenRowWarehouseModal(false);
                  }}
                  setFilterState={setWarehousesFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>

              {/* ========== ROW PROJECT MODAL ========== */}
              <GenericModal
                size="lg"
                classes="!bg-black/10"
                title="Select Project"
                open={openRowProjectModal}
                setOpenModal={setOpenRowProjectModal}
                disableSaveBtn
              >
                <DataGrid
                  maxHeight="400px"
                  data={projectsData}
                  selectDisabled={false}
                  loading={projectLoading}
                  columns={singleColumnTable}
                  fetchMore={fetchMoreProjects}
                  disabledActions={{ add: true }}
                  selectedItems={rowProjectId}
                  setSelectedItems={(val) => {
                    setRowProjectId(val as string);
                    setOpenRowProjectModal(false);
                  }}
                  setFilterState={setProjectsFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>

              {/* ========== ROW RESPONSIBILITY CENTER MODAL ========== */}
              <GenericModal
                classes="!bg-black/10"
                title="Select Responsibility Center"
                open={openRowResponsibilityModal}
                setOpenModal={setOpenRowResponsibilityModal}
                disableSaveBtn
              >
                <DataGrid
                  selectDisabled={false}
                  columns={singleColumnTable}
                  disabledActions={{ add: true }}
                  data={responsibilityCentersData}
                  selectedItems={rowResponsibilityCenterId}
                  setSelectedItems={(val) => {
                    setRowResponsibilityCenterId(val as string);
                    setOpenRowResponsibilityModal(false);
                  }}
                  loading={responsibilityCenterLoading}
                  fetchMore={fetchMoreResponsibilityCenters}
                  setFilterState={setResponsibilityCentersFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>
            </Form>
          );
        }}
      </Formik>
    </div>
  );
};

export default SelectProduct;
