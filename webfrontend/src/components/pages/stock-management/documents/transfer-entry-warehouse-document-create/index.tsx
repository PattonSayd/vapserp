import { Form, Formik, FormikProps } from "formik";
import { toast } from "react-toastify";
import FormInputs from "./form-inputs";
import Button from "@/components/ui/button";
import SelectProduct from "./select-product";
import ProductsTable from "./products-table";
import CellUnitModal from "./cell-stock-unit-modal";
import CellProjectModal from "./cell-project-modal";
import DataGrid from "@/components/common/data-grid";
import { IBaseDocument } from "@/types/api/document";
import CellWarehouseModal from "./cell-warehouse-modal";
import useUserDefaults from "@/hooks/use-user-defaults";
import { IUserDefaults } from "@/types/api/user-defaults";
import { IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import CellResponsibilityCenterModal from "./cell-responsibility-center-modal";
import React, { useState, useEffect, useCallback, useRef, useMemo } from "react";
import { getAllProjects } from "@/services/stock-management/project-definition-card";
import { createNewWarehouseEntry, updateWarehouseEntry } from "@/services/documents/transfer-entry-warehouse-document";
import { getAllWarehouses, PAGE_SIZE } from "@/services/stock-management/warehouse-definition-card";
import {  getProductById } from "@/services/stock-management/product-definition-card";
import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";
import { getAllResponsibilityCenter } from "@/services/stock-management/responsibility-center-definition-card";
import { singleColumnTable, warehouseTableColumns } from "@/consts/table-columns";
import { transferEntryWarehouseDocumentValidationSchema } from "@/validations/stock-management/transfer-entry-warehouse-document";
import StockTable from "@/components/common/tables/stock-table";

// Document form values interface
interface IDocumentFormValues {
  documentSerial: string;
  documentDate: string;
  warehouseId: string;
  warehouseName: string;
  projectId: string;
  projectName: string;
  responsibilityCenterId: string;
  responsibilityCenterName: string;
  externalDocumentNumber: string;
  externalDocumentDate: string;
}

// Detail change interface for PATCH
interface IDetailChange {
  value: Partial<ISelectedProductForTransferEntry> & { id?: string };
  operation: "ADD" | "REPLACE" | "REMOVE";
}

// PATCH payload interface
interface IPatchPayload {
  documentDate?: string;
  documentSerial?: {
    present: boolean;
    value?: string;
  };
  externalDocumentNumber?: string;
  externalDocumentDate?: string;
  details?: IDetailChange[];
}

const TransferEntryWarehouseDocument = () => {
  // ========== MODE STATE ==========
  const [mode, setMode] = useState<"create" | "edit">("create");
  const [selectedDocumentForEdit, setSelectedDocumentForEdit] = useState<IBaseDocument | null>(null);
  
  // Store original values for comparison
  const [originalDocumentValues, setOriginalDocumentValues] = useState<IDocumentFormValues | null>(null);
  const [originalProducts, setOriginalProducts] = useState<ISelectedProductForTransferEntry[]>([]);

  // ========== MODAL STATES ==========
  const [openProjectModal, setOpenProjectModal] = useState(false);
  const [openProductModal, setOpenProductModal] = useState(false);
  const [openWarehouseModal, setOpenWarehouseModal] = useState(false);
  const [openResponsibilityCenterModal, setOpenResponsibilityCenterModal] = useState(false);

  // Cell Editor Modal States
  const [openCellUnitModal, setOpenCellUnitModal] = useState(false);
  const [openCellProjectModal, setOpenCellProjectModal] = useState(false);
  const [openCellWarehouseModal, setOpenCellWarehouseModal] = useState(false);
  const [openCellResponsibilityModal, setOpenCellResponsibilityModal] = useState(false);

  // ========== PRODUCT & ROW STATES ==========
  const [selectedUnitId, setSelectedUnitId] = useState<string>("");
  const [selectedProducts, setSelectedProducts] = useState<ISelectedProductForTransferEntry[]>([]);
  const [selectedProductId, setSelectedProductId] = useState<string>("");
  const [currentEditingRow, setCurrentEditingRow] = useState<number | null>(null);

  // ========== EDIT MODE STATES ==========
  const [editingProduct, setEditingProduct] = useState<ISelectedProductForTransferEntry | null>(null);

  // ========== HEADER STATES ==========
  const [projectId, setProjectId] = useState<string>("");
  const [warehouseId, setWarehouseId] = useState<string>("");
  const [responsibilityCenterId, setResponsibilityCenterId] = useState<string>("");
  const [selectedCurrency, setSelectedCurrency] = useState<string | null>(null);

  // ========== FORMIK REF ==========
  const formikRef = useRef<FormikProps<IDocumentFormValues> | null>(null);

  // ========== USER DEFAULTS ==========
  const userDefaults: IUserDefaults | null = useUserDefaults();

  // ========== DATA FETCHING ==========
  const { data: projectsData, loading: projectLoading, fetchMore: fetchMoreProjects, setFilterState: setProjectsFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllProjects, pageSize: PAGE_SIZE });
  const { data: warehousesData, loading: warehouseLoading, fetchMore: fetchMoreWarehouses, setFilterState: setWarehousesFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllWarehouses, pageSize: PAGE_SIZE });
  const { data: responsibilityCentersData, loading: responsibilityCenterLoading, fetchMore: fetchMoreResponsibilityCenters, setFilterState: setResponsibilityCentersFilters } = useInfiniteFetch<IStockItem>({ fetcher: getAllResponsibilityCenter, pageSize: PAGE_SIZE });

  // ========== AUTO UPDATE PRODUCTS WHEN HEADER VALUES CHANGE ==========
  useEffect(() => {
    if (selectedProducts.length > 0) {
      const warehouseName = warehousesData.find((item) => item.id === warehouseId)?.name || "";
      const projectName = projectsData.find((item) => item.id === projectId)?.name || "";
      const responsibilityCenterName = responsibilityCentersData.find((item) => item.id === responsibilityCenterId)?.name || "";

      setSelectedProducts((prev) =>
        prev.map((product) => ({
          ...product,
          warehouseId: warehouseId,
          warehouseName: warehouseName,
          projectId: projectId,
          projectName: projectName,
          responsibilityCenterId: responsibilityCenterId,
          responsibilityCenterName: responsibilityCenterName,
        }))
      );
    }
  }, [warehouseId, projectId, responsibilityCenterId, warehousesData, projectsData, responsibilityCentersData, selectedProducts.length]);

  // ========== HELPER FUNCTIONS ==========
  const recalculateLineNumbers = (products: ISelectedProductForTransferEntry[]): ISelectedProductForTransferEntry[] => {
    return products.map((product, index) => ({
      ...product,
      lineNumber: index + 1,
    }));
  };

  // COMPARE AND GET CHANGED FIELDS
  const getChangedFields = useCallback((currentValues: IDocumentFormValues, originalValues: IDocumentFormValues | null): Partial<IDocumentFormValues> | null => {
    if (!originalValues) return null;
    
    const changes: Partial<IDocumentFormValues> = {};
    
    (Object.keys(currentValues) as Array<keyof IDocumentFormValues>).forEach((key) => {
      if (currentValues[key] !== originalValues[key]) {
        changes[key] = currentValues[key];
      }
    });
    
    return Object.keys(changes).length > 0 ? changes : null;
  }, []);

  // COMPARE PRODUCTS - Returns details with operations
  const getChangedProducts = useCallback((currentProducts: ISelectedProductForTransferEntry[], originalProducts: ISelectedProductForTransferEntry[]): IDetailChange[] | null => {
    const details: IDetailChange[] = [];
    
    // Check for new and modified products
    currentProducts.forEach((current) => {
      const original = originalProducts.find(p => p.id === current.id);
      
      if (!original) {
        // ADD operation - new product
        details.push({
          value: {
            lineNumber: current.lineNumber,
            productId: current.productId || current.id || "",
            toWarehouseId: current.warehouseId || warehouseId || "",
            quantity: Number(current.quantity) || 0,
            stockUnitId: current.stockUnitId || "",
            unitPrice: Number(current.unitPrice) || 0,
            subTotal: Number(current.amount) || 0,
            netAmount: Number(current.amount) || 0,
            batchId: current.batchId || "",
            responsibilityCenterId: current.responsibilityCenterId || responsibilityCenterId || "",
            projectId: current.projectId || projectId || "",
            lineDescription: current.comment || current.lineDescription || "",
            serialNumbers: current.serialNumbers || [],
            colors: current.colors || [],
            sizes: current.sizes || [],
          },
          operation: "ADD"
        });
      } else {
        // REPLACE operation - only changed fields
        const changes: Partial<ISelectedProductForTransferEntry> & { id: string } = {
          id: original.id || ""
        };
        
        let hasChanges = false;
        
        if (current.lineNumber !== original.lineNumber) {
          changes.lineNumber = current.lineNumber;
          hasChanges = true;
        }
        
        if (Number(current.quantity) !== Number(original.quantity)) {
          changes.quantity = Number(current.quantity);
          hasChanges = true;
        }
        
        if (Number(current.unitPrice) !== Number(original.unitPrice)) {
          changes.unitPrice = Number(current.unitPrice);
          hasChanges = true;
        }
        
        if (Number(current.amount) !== Number(original.amount)) {
          changes.subTotal = Number(current.amount);
          changes.netAmount = Number(current.amount);
          hasChanges = true;
        }
        
        if (current.stockUnitId !== original.stockUnitId) {
          changes.stockUnitId = current.stockUnitId;
          hasChanges = true;
        }
        
        if (current.warehouseId !== original.warehouseId) {
          changes.toWarehouseId = current.warehouseId;
          hasChanges = true;
        }
        
        if (current.projectId !== original.projectId) {
          changes.projectId = current.projectId;
          hasChanges = true;
        }
        
        if (current.responsibilityCenterId !== original.responsibilityCenterId) {
          changes.responsibilityCenterId = current.responsibilityCenterId;
          hasChanges = true;
        }
        
        if ((current.comment || "") !== (original.comment || "")) {
          changes.lineDescription = current.comment || "";
          hasChanges = true;
        }
        
        if (current.batchId !== original.batchId) {
          changes.batchId = current.batchId;
          hasChanges = true;
        }
        
        if (JSON.stringify(current.serialNumbers || []) !== JSON.stringify(original.serialNumbers || [])) {
          changes.serialNumbers = current.serialNumbers || [];
          hasChanges = true;
        }
        
        if (JSON.stringify(current.colors || []) !== JSON.stringify(original.colors || [])) {
          changes.colors = current.colors || [];
          hasChanges = true;
        }
        
        if (JSON.stringify(current.sizes || []) !== JSON.stringify(original.sizes || [])) {
          changes.sizes = current.sizes || [];
          hasChanges = true;
        }
        
        if (hasChanges) {
          details.push({
            value: changes,
            operation: "REPLACE"
          });
        }
      }
    });
    
    // REMOVE operation - deleted products
    originalProducts.forEach((original) => {
      const exists = currentProducts.find(current => current.id === original.id);
      if (!exists && original.id) {
        details.push({
          value: { id: original.id },
          operation: "REMOVE"
        });
      }
    });
    
    return details.length > 0 ? details : null;
  }, [warehouseId, projectId, responsibilityCenterId]);

  // ========== RESET FORM ==========
  const handleReset = useCallback(() => {
    setSelectedProducts([]);
    setMode("create");
    setSelectedDocumentForEdit(null);
    setOriginalDocumentValues(null);
    setOriginalProducts([]);
    setEditingProduct(null);
    setProjectId(userDefaults?.project?.id || "");
    setWarehouseId(userDefaults?.warehouse?.id || "");
    setResponsibilityCenterId(userDefaults?.responsibilityCenter?.id || "");
    
    if (formikRef.current) {
      formikRef.current.resetForm();
    }
  }, [userDefaults]);

  // ========== PRODUCT SELECTION HANDLER ==========
  const handleSelectProduct = useCallback((newPayload: ISelectedProductForTransferEntry | null, modeParam: "add" | "edit" = "add", id: string = "") => {
      setOpenProductModal(false);
    
    if (modeParam === "edit" && editingProduct) {
      setSelectedProducts((prev) =>
        prev.map((product) =>
          product.lineNumber === editingProduct.lineNumber
            ? { ...product, ...newPayload }
            : product
        )
      );
      
      setEditingProduct(null);
      toast.success("Product updated successfully");
      return;
    }
    
    if (newPayload) {
      if (!id && newPayload.productId) {
        const warehouseName = warehousesData.find((item) => item.id === (newPayload.warehouseId || warehouseId))?.name || "";
        const projectName = projectsData.find((item) => item.id === (newPayload.projectId || projectId))?.name || "";
        const responsibilityCenterName = responsibilityCentersData.find((item) => item.id === (newPayload.responsibilityCenterId || responsibilityCenterId))?.name || "";

        const payload: ISelectedProductForTransferEntry = {
          ...newPayload,
          lineNumber: selectedProducts.length + 1,
          warehouseName,
          projectName,
          responsibilityCenterName,
        };

        setSelectedProducts([...selectedProducts, payload]);
        toast.success("Product added successfully");
        return;
      }

    }

    const activeProductId = id || selectedProductId;
    if (!activeProductId) return;

    getProductById(activeProductId).then((data) => {
      let mainUnit = null;

      if (selectedUnitId) {
        mainUnit = data?.units?.find((unit) => unit.id === selectedUnitId);
      }

      if (!mainUnit) {
        mainUnit = data?.units?.find((unit) => unit.mainUnit);
      }

      const projectName = projectsData.find((item) => item?.id === projectId)?.name || "";
      const warehouseName = warehousesData.find((item) => item?.id === warehouseId)?.name || "";
      const responsibilityCenterName = responsibilityCentersData.find((item) => item?.id === responsibilityCenterId)?.name || "";
      
      const payload: ISelectedProductForTransferEntry = {
        ...data,
        productId: data?.id,
        lineNumber: selectedProducts.length + 1,
        quantity: 1,
        unitPrice: 0,
        amount: 0,
        subTotal: 0,
        netAmount: 0,
        stockUnitId: mainUnit?.id || "",
        stockUnitName: mainUnit?.unitCode || "",
        warehouseId: warehouseId || "",
        warehouseName,
        toWarehouseId: warehouseId || "",
        toWarehouseName: warehouseName,
        projectId: projectId || "",
        projectName,
        responsibilityCenterId: responsibilityCenterId || "",
        responsibilityCenterName,
        batchId: "",
        expenseId: "",
        comment: "",
        lineDescription: "",
        serialNumbers: [],
        colors: [],
        sizes: [],
        ...(newPayload || {}),
      };

      const updatedProducts = recalculateLineNumbers([...selectedProducts, payload]);
      setSelectedProducts(updatedProducts);
      setSelectedProductId("");
      setSelectedUnitId("");
      toast.success("Product added successfully");
    }).catch(error => {
      console.error("Failed to add product:", error);
      toast.error("Failed to add product");
    });
  }, [editingProduct, selectedProductId, selectedUnitId, warehouseId, projectId, responsibilityCenterId, selectedProducts, warehousesData, projectsData, responsibilityCentersData]);

  // ========== EDIT PRODUCT HANDLER ==========
  const handleEditProduct = useCallback((product: ISelectedProductForTransferEntry) => {
    setEditingProduct(product);
    window.scrollTo({ top: 0, behavior: "smooth" });
  }, []);

  // ========== CANCEL EDIT ==========
  const handleCancelEdit = useCallback(() => {
    setEditingProduct(null);
  }, []);

  // ========== FORM SUBMIT HANDLER ==========
  const handleSubmit = useCallback((values: IDocumentFormValues) => {
    if (selectedProducts.length === 0) {
      toast.error("Please add at least one product");
      return;
    }

    if (mode === "edit" && selectedDocumentForEdit) {
      // PATCH REQUEST
      const documentChanges = getChangedFields(values, originalDocumentValues);
      const productDetails = getChangedProducts(selectedProducts, originalProducts);
      
      const patchPayload: IPatchPayload = {};
      
      // Document-level changes
      if (documentChanges) {
        if (documentChanges.documentDate) {
          patchPayload.documentDate = documentChanges.documentDate;
        }
        if (documentChanges.documentSerial !== undefined) {
          patchPayload.documentSerial = {
            present: !!documentChanges.documentSerial,
            ...(documentChanges.documentSerial && { value: documentChanges.documentSerial })
          };
        }
        if (documentChanges.externalDocumentNumber) {
          patchPayload.externalDocumentNumber = documentChanges.externalDocumentNumber;
        }
        if (documentChanges.externalDocumentDate) {
          patchPayload.externalDocumentDate = documentChanges.externalDocumentDate;
        }
      }
      
      // Product details with operations
      if (productDetails) {
        patchPayload.details = productDetails;
      }
      
      const hasChanges = Object.keys(patchPayload).length > 0;
      
      if (!hasChanges) {
        toast.info("No changes detected");
        return;
      }


      updateWarehouseEntry(selectedDocumentForEdit.id, patchPayload)
        .then((res) => {
          if (res.success) {
            toast.success("Document updated successfully");
            handleReset();
          }
        }).catch((err) => {
          toast(err);
        });
        
    } else {
      // POST REQUEST (CREATE)
      const payload = {
        documentSerial: values.documentSerial || "",
        documentDate: values.documentDate || new Date().toISOString().split("T")[0],
        externalDocumentNumber: values.externalDocumentNumber || "",
        externalDocumentDate: values.externalDocumentDate || new Date().toISOString().split("T")[0],
        details: selectedProducts.map((product, index) => ({
          lineNumber: index + 1,
          productId: product.id || product.productId || "",
          toWarehouseId: product.warehouseId || warehouseId || "",
          quantity: Number(product.quantity) || 0,
          stockUnitId: product.stockUnitId || "",
          unitPrice: Number(product.unitPrice) || 0,
          subTotal: Number(product.amount) || 0,
          netAmount: Number(product.amount) || 0,
          batchId: product.batchId || "",
          responsibilityCenterId: product.responsibilityCenterId || responsibilityCenterId || "",
          projectId: product.projectId || projectId || "",
          lineDescription: product.comment || "",
          serialNumbers: product.serialNumbers || [],
          colors: product.colors || [],
          sizes: product.sizes || [],
        })),
      };

      createNewWarehouseEntry(payload)
        .then((res) => {
          if (res.success) {
            setSelectedProducts([]);
            
            if (formikRef.current) {
              formikRef.current.resetForm();
            }
          }
        })
    }
  }, [
    mode, 
    selectedProducts, 
    selectedDocumentForEdit, 
    originalDocumentValues, 
    originalProducts, 
    getChangedFields, 
    getChangedProducts,
    warehouseId,
    projectId,
    responsibilityCenterId,
    handleReset,
  ]);

  // ========== DYNAMIC INITIAL VALUES ==========
  const transferEntryWarehouseDocumentInitialValues: IDocumentFormValues = useMemo(() => {
    if (mode === "edit" && selectedDocumentForEdit) {
      const initialValues: IDocumentFormValues = {
        documentSerial: selectedDocumentForEdit.documentSerial || "",
        documentDate: selectedDocumentForEdit.documentDate || new Date().toISOString().split("T")[0],
        warehouseId: typeof selectedDocumentForEdit.warehouseId === 'string' ? selectedDocumentForEdit.warehouseId : "",
        warehouseName: warehousesData.find(w => w.id === selectedDocumentForEdit.warehouseId)?.name || "",
        projectId: typeof selectedDocumentForEdit.projectId === 'string' ? selectedDocumentForEdit.projectId : "",
        projectName: projectsData.find(p => p.id === selectedDocumentForEdit.projectId)?.name || "",
        responsibilityCenterId: typeof selectedDocumentForEdit.responsibilityCenterId === 'string' ? selectedDocumentForEdit.responsibilityCenterId : "",
        responsibilityCenterName: responsibilityCentersData.find(r => r.id === selectedDocumentForEdit.responsibilityCenterId)?.name || "",
        externalDocumentNumber: selectedDocumentForEdit.externalDocumentNumber || "",
        externalDocumentDate: selectedDocumentForEdit.externalDocumentDate || new Date().toISOString().split("T")[0],
      };
      
      setOriginalDocumentValues(initialValues);
      return initialValues;
    }
    
    return {
      documentSerial: (userDefaults && userDefaults.docPrefix) || "",
      documentDate: new Date().toISOString().split("T")[0],
      warehouseId: userDefaults?.warehouse?.id || "",
      warehouseName: userDefaults?.warehouse?.name || "",
      projectId: userDefaults?.project?.id || "",
      projectName: userDefaults?.project?.name || "",
      responsibilityCenterId: userDefaults?.responsibilityCenter?.id || "",
      responsibilityCenterName: userDefaults?.responsibilityCenter?.name || "",
      externalDocumentNumber: "",
      externalDocumentDate: new Date().toISOString().split("T")[0],
    };
  }, [mode, selectedDocumentForEdit, userDefaults, warehousesData, projectsData, responsibilityCentersData]);

  useEffect(() => {
    if (mode === "edit" && selectedProducts.length > 0 && originalProducts.length === 0) {
      setOriginalProducts(JSON.parse(JSON.stringify(selectedProducts)));
    }
  }, [mode, selectedProducts, originalProducts]);

  useEffect(() => {
    if (mode === "create") {
      setProjectId(userDefaults?.project?.id || "");
      setWarehouseId(userDefaults?.warehouse?.id || "");
      setResponsibilityCenterId(userDefaults?.responsibilityCenter?.id || "");
    }
  }, [userDefaults, mode]);

  return (
    <div className="relative pb-[50px] flex flex-col gap-6">
      <Formik<IDocumentFormValues>
        innerRef={formikRef}
        initialValues={transferEntryWarehouseDocumentInitialValues}
        validationSchema={transferEntryWarehouseDocumentValidationSchema}
        onSubmit={handleSubmit}
        enableReinitialize
      >
        {({ setFieldValue }) => {
          return (
            <Form>
              <FormInputs
                setOpenProjectModal={setOpenProjectModal}
                setOpenWarehouseModal={setOpenWarehouseModal}
                setOpenResponsibilityCenterModal={setOpenResponsibilityCenterModal}
                setMode={setMode}
                setSelectedProducts={setSelectedProducts}
                setSelectedDocumentForEdit={setSelectedDocumentForEdit}
                setProjectId={setProjectId}
                setWarehouseId={setWarehouseId}
                setResponsibilityCenterId={setResponsibilityCenterId}
              />

              <GenericModal
                size="lg"
                classes="!bg-black/10"
                title="Select warehouse"
                open={openWarehouseModal}
                setOpenModal={setOpenWarehouseModal}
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
                  selectedItems={warehouseId}
                  setSelectedItems={(val) => {
                    const selectedId = val as string;
                    const selectedName = warehousesData.find((item) => item.id === selectedId)?.name || "";
                    setWarehouseId(selectedId);
                    setFieldValue("warehouseId", selectedId);
                    setFieldValue("warehouseName", selectedName);
                    setOpenWarehouseModal(false);
                  }}
                  setFilterState={setWarehousesFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>

              <GenericModal
                size="lg"
                classes="!bg-black/10"
                title="Select project"
                open={openProjectModal}
                setOpenModal={setOpenProjectModal}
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
                  selectedItems={projectId}
                  setSelectedItems={(val) => {
                    const selectedId = val as string;
                    const selectedName = projectsData.find((item) => item.id === selectedId)?.name || "";
                    setProjectId(selectedId);
                    setFieldValue("projectId", selectedId);
                    setFieldValue("projectName", selectedName);
                    setOpenProjectModal(false);
                  }}
                  setFilterState={setProjectsFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>

              <GenericModal
                classes="!bg-black/10"
                title="Select Responsibility Center"
                open={openResponsibilityCenterModal}
                setOpenModal={setOpenResponsibilityCenterModal}
                disableSaveBtn
              >
                <DataGrid
                  selectDisabled={false}
                  columns={singleColumnTable}
                  disabledActions={{ add: true }}
                  data={responsibilityCentersData}
                  selectedItems={responsibilityCenterId}
                  setSelectedItems={(val) => {
                    const selectedId = val as string;
                    const selectedName = responsibilityCentersData.find((item) => item.id === selectedId)?.name || "";
                    setResponsibilityCenterId(selectedId);
                    setFieldValue("responsibilityCenterId", selectedId);
                    setFieldValue("responsibilityCenterName", selectedName);
                    setOpenResponsibilityCenterModal(false);
                  }}
                  loading={responsibilityCenterLoading}
                  fetchMore={fetchMoreResponsibilityCenters}
                  rowKeyField="id"
                  setFilterState={setResponsibilityCentersFilters}
                  isColumnSearchEnabled={true}
                />
              </GenericModal>

      
             <StockTable
                modalOpen={openProductModal}
                setModalOpen={setOpenProductModal}
                withModal
                maxHeight="400px"
                selectDisabled={false}
                disabledActions={{ add: true }}
                selectedItems={selectedProductId}
                setSelectedItems={(val) => {
                  setSelectedProductId(val as string);
                  handleSelectProduct(null, "add", Array.isArray(val) ? val[0] : (val as string));
                }}
                isColumnSearchEnabled={true}
                onAddClick={() => setOpenProductModal(true)}
              />


              <CellWarehouseModal
                open={openCellWarehouseModal}
                setOpen={setOpenCellWarehouseModal}
                warehousesData={warehousesData}
                warehouseLoading={warehouseLoading}
                fetchMoreWarehouses={fetchMoreWarehouses}
                currentEditingRow={currentEditingRow}
                setCurrentEditingRow={setCurrentEditingRow}
                selectedProducts={selectedProducts}
                setSelectedProducts={setSelectedProducts}
              />

              <CellUnitModal
                open={openCellUnitModal}
                setOpen={setOpenCellUnitModal}
                selectedProducts={selectedProducts}
                setSelectedProducts={setSelectedProducts}
                currentEditingRow={currentEditingRow}
                setCurrentEditingRow={setCurrentEditingRow}
                unitData={
                  selectedProducts.find((p) => p.lineNumber === currentEditingRow)?.units || []
                }
              />

              <CellProjectModal
                setSelectedProducts={setSelectedProducts}
                projectsData={projectsData}
                projectLoading={projectLoading}
                open={openCellProjectModal}
                setOpen={setOpenCellProjectModal}
                fetchMoreProjects={fetchMoreProjects}
                currentEditingRow={currentEditingRow}
                setCurrentEditingRow={setCurrentEditingRow}
                selectedProducts={selectedProducts}
              />

              <CellResponsibilityCenterModal
                open={openCellResponsibilityModal}
                selectedProducts={selectedProducts}
                currentEditingRow={currentEditingRow}
                setOpen={setOpenCellResponsibilityModal}
                setSelectedProducts={setSelectedProducts}
                setCurrentEditingRow={setCurrentEditingRow}
                responsibilityCentersData={responsibilityCentersData}
                responsibilityCenterLoading={responsibilityCenterLoading}
                fetchMoreResponsibilityCenters={fetchMoreResponsibilityCenters}
              />

              <div className="flex justify-end mt-4 gap-2 absolute bottom-0 right-0">
                <Button
                  type="button"
                  onClick={handleReset}
                  classes="!bg-transparent !text-black border-1 border-gray-200 px-4 py-1.5"
                >
                  {mode === "edit" ? "Cancel" : "Reset"}
                </Button>
                <Button type="submit" classes="px-4 py-1.5">
                  {mode === "edit" ? "Update" : "Save"}
                </Button>
              </div>
            </Form>
          );
        }}
      </Formik>

      <SelectProduct
        mode={mode}
        warehouseId={warehouseId}
        projectId={projectId}
        responsibilityCenterId={responsibilityCenterId}
        setSelectedUnitId={setSelectedUnitId}
        setSelectedCurrency={setSelectedCurrency}
        setSelectedProductId={setSelectedProductId}
        handleSelectProduct={handleSelectProduct}
        editingProduct={editingProduct}
        onEditComplete={handleCancelEdit}
      />

      <ProductsTable
        warehouseId={warehouseId}
        selectedProducts={selectedProducts}
        setSelectedProducts={setSelectedProducts}
        setOpenProductModal={setOpenProductModal}
        setCurrentEditingRow={setCurrentEditingRow}
        setOpenCellWarehouseModal={setOpenCellWarehouseModal}
        setOpenCellUnitModal={setOpenCellUnitModal}
        setOpenCellProjectModal={setOpenCellProjectModal}
        setOpenCellResponsibilityModal={setOpenCellResponsibilityModal}
        onEditProduct={handleEditProduct}
      />

      {selectedProducts.length > 0 && (
        <div className="paper text-xs w-fit !p-2 absolute bottom-0 right-[155px] bg-base-50">
          Total Amount:{" "}
          <span className="font-medium">
            {selectedProducts
              .reduce((acc, product) => acc + (Number(product.amount) || 0), 0)
              .toFixed(2)} {selectedCurrency}
          </span>
        </div>
      )}
    </div>
  );
};

export default TransferEntryWarehouseDocument;