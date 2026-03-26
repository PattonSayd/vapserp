import Units from "./units";
import Prices from "./prices";
import Barcodes from "./barcodes";
import Parameters from "./parameters";
import { Form, Formik } from "formik";
import { toast } from "react-toastify";
import React, { useState } from "react";
import Button from "@/components/ui/button";
import { EProductType } from "@/enums/stock";
import createOptions from "@/utils/create-options";
import MainGroupWatcher from "./main-group-watcher";
import { SquareArrowOutUpRight } from "lucide-react";
import DataGrid from "@/components/common/data-grid";
import WarehouseParameters from "./warehouse-parameters";
import InternalTabs from "@/components/common/internal-tabs";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import { customersTableColumns, singleColumnTable } from "@/consts/table-columns";
import { createNewProduct } from "@/services/stock-management/product-definition-card";
import { getAllShelvesWithPagination, PAGE_SIZE as SHELF_PAGE_SIZE } from "@/services/stock-management/shelf-definition-card";
import { getAllBrandsWithPagination, PAGE_SIZE as BRAND_PAGE_SIZE } from "@/services/stock-management/brand-model-definition-card";
import { getAllCustomersWithPagination, PAGE_SIZE as CUSTOMER_PAGE_SIZE } from "@/services/stock-management/customer-definition-card";
import { getAllCategoriesWithPagination, PAGE_SIZE as CATEGORY_PAGE_SIZE } from "@/services/stock-management/category-definition-card";
import { getAllSubGroupsWithPagination, PAGE_SIZE as SUB_GROUP_PAGE_SIZE } from "@/services/stock-management/sub-group-definition-card";
import { getAllMainGroupsWithPagination, PAGE_SIZE as MAIN_GROUP_PAGE_SIZE } from "@/services/stock-management/main-group-definition-card";
import { productDefinitionInitialValues, productDefinitionValidationSchema } from "@/validations/stock-management/product-definition-card";
import { getAllManufacturersWithPagination, PAGE_SIZE as MANUFACTURER_PAGE_SIZE } from "@/services/stock-management/manufacturer-definition-card";
import { ICreatePriceForStock, IProductCreateValues, ISelectedBarcodes, ISelectedUnit, IWarehouseParameter, IWarehouseParameterForAPI } from "@/types/api/stock-management/product-definition-card";

const ProductDefinitionCardCreate = () => {
  const [activeTab, setActiveTab] = useState(0);
  const [openBrandModal, setOpenBrandModal] = useState(false);
  const [openShelfModal, setOpenShelfModal] = useState(false);
  const [openCategoryModal, setOpenCategoryModal] = useState(false);
  const [openSubGroupModal, setOpenSubGroupModal] = useState(false);
  const [openSupplierModal, setOpenSupplierModal] = useState(false);
  const [openMainGroupModal, setOpenMainGroupModal] = useState(false);
  const [openManufacturerModal, setOpenManufacturerModal] = useState(false);

  const [selectedUnits, setSelectedUnits] = useState<ISelectedUnit[] | []>([]);
  const [selectedPrices, setSelectedPrices] = useState<ICreatePriceForStock[]>([]);
  const [selectedBarcodes, setSelectedBarcodes] = useState<ISelectedBarcodes[] | []>([]);
  const [selectedWarehouseParameters, setSelectedWarehouseParameters] = useState<IWarehouseParameter[]>([]);
  

  const [mainGroupData, setMainGroupData] = useState<IStockItem[]>([]);
  const [mainGroupLoading, setMainGroupLoading] = useState(false);
  const [mainGroupFilters, setMainGroupFilters] = useState<IFilter[]>([]);
  const [mainGroupPageNumber, setMainGroupPageNumber] = useState(0);
  const [mainGroupTotalElements, setMainGroupTotalElements] = useState(0);

  const [subGroupData, setSubGroupData] = useState<IStockItem[]>([]);
  const [subGroupLoading, setSubGroupLoading] = useState(false);
  const [subGroupBaseFilters, setSubGroupBaseFilters] = useState<IFilter[]>([]);
  const [subGroupSearchFilters, setSubGroupSearchFilters] = useState<IFilter[]>([]);
  const [subGroupPageNumber, setSubGroupPageNumber] = useState(0);
  const [subGroupTotalElements, setSubGroupTotalElements] = useState(0);

  const [manufacturerData, setManufacturerData] = useState<IStockItem[]>([]);
  const [manufacturerLoading, setManufacturerLoading] = useState(false);
  const [manufacturerFilters, setManufacturerFilters] = useState<IFilter[]>([]);
  const [manufacturerPageNumber, setManufacturerPageNumber] = useState(0);
  const [manufacturerTotalElements, setManufacturerTotalElements] = useState(0);

  const [brandData, setBrandData] = useState<IStockItem[]>([]);
  const [brandLoading, setBrandLoading] = useState(false);
  const [brandFilters, setBrandFilters] = useState<IFilter[]>([]);
  const [brandPageNumber, setBrandPageNumber] = useState(0);
  const [brandTotalElements, setBrandTotalElements] = useState(0);

  const [categoryData, setCategoryData] = useState<IStockItem[]>([]);
  const [categoryLoading, setCategoryLoading] = useState(false);
  const [categoryFilters, setCategoryFilters] = useState<IFilter[]>([]);
  const [categoryPageNumber, setCategoryPageNumber] = useState(0);
  const [categoryTotalElements, setCategoryTotalElements] = useState(0);

  const [shelfData, setShelfData] = useState<IStockItem[]>([]);
  const [shelfLoading, setShelfLoading] = useState(false);
  const [shelfFilters, setShelfFilters] = useState<IFilter[]>([]);
  const [shelfPageNumber, setShelfPageNumber] = useState(0);
  const [shelfTotalElements, setShelfTotalElements] = useState(0);

  const [supplierData, setSupplierData] = useState<IStockItem[]>([]);
  const [supplierLoading, setSupplierLoading] = useState(false);
  const [supplierFilters, setSupplierFilters] = useState<IFilter[]>([]);
  const [supplierPageNumber, setSupplierPageNumber] = useState(0);
  const [supplierTotalElements, setSupplierTotalElements] = useState(0);

  const fetchMainGroups = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setMainGroupLoading(true);
      try {
        const { content, page: pageMeta } = await getAllMainGroupsWithPagination(
          page,
          currentFilters
        );
        setMainGroupData(content);
        setMainGroupTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setMainGroupLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    if (openMainGroupModal) {
      setMainGroupPageNumber(0);
      setMainGroupFilters([]);
    }
  }, [openMainGroupModal]);

  React.useEffect(() => {
    if (!openMainGroupModal) return;
    fetchMainGroups(mainGroupPageNumber, mainGroupFilters);
  }, [fetchMainGroups, mainGroupPageNumber, mainGroupFilters, openMainGroupModal]);

  const handleMainGroupFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setMainGroupFilters(newFilters);
    setMainGroupPageNumber(0);
  }, []);

  const fetchManufacturers = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setManufacturerLoading(true);
      try {
        const { content, page: pageMeta } = await getAllManufacturersWithPagination(
          page,
          currentFilters
        );
        setManufacturerData(content);
        setManufacturerTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setManufacturerLoading(false);
      }
    },
    []
  );

  const fetchSubGroups = React.useCallback(
    async (page: number, baseFilters: IFilter[], searchFilters: IFilter[]) => {
      setSubGroupLoading(true);
      try {
        const mergedFilters = [...baseFilters, ...searchFilters];
        const { content, page: pageMeta } = await getAllSubGroupsWithPagination(page, mergedFilters);
        setSubGroupData(content);
        setSubGroupTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setSubGroupLoading(false);
      }
    },
    []
  );

  const fetchBrands = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setBrandLoading(true);
      try {
        const { content, page: pageMeta } = await getAllBrandsWithPagination(page, currentFilters);
        setBrandData(content);
        setBrandTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setBrandLoading(false);
      }
    },
    []
  );

  const fetchCategories = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setCategoryLoading(true);
      try {
        const { content, page: pageMeta } = await getAllCategoriesWithPagination(page, currentFilters);
        setCategoryData(content);
        setCategoryTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setCategoryLoading(false);
      }
    },
    []
  );

  const fetchShelves = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setShelfLoading(true);
      try {
        const { content, page: pageMeta } = await getAllShelvesWithPagination(page, currentFilters);
        setShelfData(content);
        setShelfTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setShelfLoading(false);
      }
    },
    []
  );

  const fetchSuppliers = React.useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setSupplierLoading(true);
      try {
        const { content, page: pageMeta } = await getAllCustomersWithPagination(page, currentFilters);
        setSupplierData(content);
        setSupplierTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setSupplierLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    if (!openSubGroupModal) return;
    fetchSubGroups(subGroupPageNumber, subGroupBaseFilters, subGroupSearchFilters);
  }, [fetchSubGroups, subGroupPageNumber, subGroupBaseFilters, subGroupSearchFilters, openSubGroupModal]);

  React.useEffect(() => {
    if (!openManufacturerModal) return;
    fetchManufacturers(manufacturerPageNumber, manufacturerFilters);
  }, [fetchManufacturers, manufacturerPageNumber, manufacturerFilters, openManufacturerModal]);

  React.useEffect(() => {
    if (!openBrandModal) return;
    fetchBrands(brandPageNumber, brandFilters);
  }, [fetchBrands, brandPageNumber, brandFilters, openBrandModal]);

  React.useEffect(() => {
    if (!openCategoryModal) return;
    fetchCategories(categoryPageNumber, categoryFilters);
  }, [fetchCategories, categoryPageNumber, categoryFilters, openCategoryModal]);

  React.useEffect(() => {
    if (!openShelfModal) return;
    fetchShelves(shelfPageNumber, shelfFilters);
  }, [fetchShelves, shelfPageNumber, shelfFilters, openShelfModal]);

  React.useEffect(() => {
    if (!openSupplierModal) return;
    fetchSuppliers(supplierPageNumber, supplierFilters);
  }, [fetchSuppliers, supplierPageNumber, supplierFilters, openSupplierModal]);

  React.useEffect(() => {
    if (!openSubGroupModal) return;
    setSubGroupPageNumber(0);
  }, [openSubGroupModal]);

  React.useEffect(() => {
    if (!openManufacturerModal) return;
    setManufacturerPageNumber(0);
  }, [openManufacturerModal]);

  React.useEffect(() => {
    if (!openBrandModal) return;
    setBrandPageNumber(0);
  }, [openBrandModal]);

  React.useEffect(() => {
    if (!openCategoryModal) return;
    setCategoryPageNumber(0);
  }, [openCategoryModal]);

  React.useEffect(() => {
    if (!openShelfModal) return;
    setShelfPageNumber(0);
  }, [openShelfModal]);

  React.useEffect(() => {
    if (!openSupplierModal) return;
    setSupplierPageNumber(0);
  }, [openSupplierModal]);

  const handleBaseSubGroupFilters = React.useCallback((newFilters: IFilter[]) => {
    setSubGroupBaseFilters(newFilters);
    setSubGroupSearchFilters([]);
    setSubGroupPageNumber(0);
  }, []);

  const handleSubGroupSearchFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setSubGroupSearchFilters(newFilters);
    setSubGroupPageNumber(0);
  }, []);

  const handleManufacturerFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setManufacturerFilters(newFilters);
    setManufacturerPageNumber(0);
  }, []);

  const handleBrandFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setBrandFilters(newFilters);
    setBrandPageNumber(0);
  }, []);

  const handleCategoryFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setCategoryFilters(newFilters);
    setCategoryPageNumber(0);
  }, []);

  const handleShelfFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setShelfFilters(newFilters);
    setShelfPageNumber(0);
  }, []);

  const handleSupplierFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setSupplierFilters(newFilters);
    setSupplierPageNumber(0);
  }, []);

  return (
    <div>
      <Formik initialValues={productDefinitionInitialValues} validationSchema={productDefinitionValidationSchema} onSubmit={async (values,{resetForm}: {resetForm: () => void}) => {
        const data: IProductCreateValues = {...values}
        data.type = EProductType[data?.type as keyof typeof EProductType];
        data.warehouses = selectedWarehouseParameters.map(param => ({
          warehouseId: param.warehouseId,
          minLevel: param.minLevel,
          maxLevel: param.maxLevel,
          availableForOrder: param.availableOrder,
          availableForSale: param.availableSale,
          availableForPurchase: param.availableBuy,
          availableForReturn: param.availableReturn,
        } as IWarehouseParameterForAPI));
        
        if(data.stockUnits.length === 0){
          toast.error("Please add at least one stock unit.");
        }else if (!data.stockUnits.some((unit) => unit.mainUnit)) {
          toast.error("Please select a main unit.");
        }else {
           const result = await createNewProduct(data);
            if (result.success) {
              resetForm();
              setActiveTab(0);
              setSelectedUnits([]);
              setSelectedPrices([]);
              setSelectedBarcodes([]);
              setSelectedWarehouseParameters([]);
            }
        }
        }}
      >
        {({ values, errors,touched,setFieldValue }) => {
          const getSingleValue = (val: string | string[]) => {
            if (Array.isArray(val)) return val[0] || "";
            return val || "";
          };
          const brandName = brandData.find((b) => b.id === values.brandId)?.name || "";
          const shelfName = shelfData.find((s) => s.shelfId === values.shelfId)?.name || "";
          const subGroupName = subGroupData.find((s) => s.id === values.subGroupId)?.name || "";
          const categoryName = categoryData.find((c) => c.id === values.categoryId)?.name || "";
          const mainGroupName = mainGroupData.find((m) => m.id === values.mainGroupId)?.name || "";
          const supplierName = supplierData.find((c) => c.id === values.supplierId)?.name || "";
          const manufacturerName = manufacturerData.find((m) => m.id === values.manufacturerId)?.name || "";

          const stockTabs = [
            { key:0,name: "Parameters",component:<Parameters values={values} setFieldValue={setFieldValue}/> },
            { key:1,name: "Units",component:<Units selectedUnits={selectedUnits} setSelectedUnits={setSelectedUnits} setFieldValue={setFieldValue}/> },
            { key:2,name: "Barcodes", disabled: selectedUnits.length === 0, component:<Barcodes selectedBarcodes={selectedBarcodes} setSelectedBarcodes={setSelectedBarcodes} selectedUnits={selectedUnits} setFieldValue={setFieldValue}/> },
            { key:3,name: "Prices", disabled: selectedUnits.length === 0, component:<Prices selectedPrices={selectedPrices} setSelectedPrices={setSelectedPrices} selectedUnits={selectedUnits} setFieldValue={setFieldValue}/> },
            { key:4,name: "Warehouse parameters", component:<WarehouseParameters selectedWarehouseParameters={selectedWarehouseParameters} setSelectedWarehouseParameters={setSelectedWarehouseParameters}/> },
          
          ]

      return (
        <div className="relative pb-[50px]">
          <Form>
            <MainGroupWatcher setSubGroupFilters={handleBaseSubGroupFilters} />

            <div className="grid grid-cols-2 xl:grid-cols-4 gap-3">
              <FormikInput name="code" label="Code" placeholder="Enter code"/>
              <FormikInput name="name" label="Full Name" placeholder="Enter full name"/>
              <FormikInput name="shortName" label="Short Name" placeholder="Enter short name"/>
              <FormikInput name="foreignName" label="Foreign Name" placeholder="Enter foreign name"/>

              <FormikSelect size="xs" name="type" label="Product Type"  options={createOptions(EProductType)} />
    
              {/* Main Group */}
              <div className={`flex gap-2 ${errors.mainGroupId && touched.mainGroupId ? "items-center" : "items-end"}`}>
                <FormikInput
          label="Main Group"
          placeholder="Select Main Group"
          readonly
          value={mainGroupName}
          name="mainGroupId"
          className="!w-full"
          endIcon={
            <SquareArrowOutUpRight
              onClick={() => setOpenMainGroupModal(true)}
              size={14}
            />
          }
        />
          
              </div>

              {/* Sub Group */}
              <div className={`flex gap-2 ${errors.subGroupId && touched.subGroupId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="subGroupId" className="!w-full" label="Sub Group" placeholder="Select Sub Group" value={subGroupName}  endIcon={
            <SquareArrowOutUpRight
               onClick={() => values.mainGroupId && setOpenSubGroupModal(true)}
               className={!values.mainGroupId ? "opacity-50 cursor-not-allowed" : "cursor-pointer"}
              size={14}
              
            />
          }/>
               
              </div>

              {/* Manufacturer */}
              <div className={`flex gap-2 ${errors.manufacturerId && touched.manufacturerId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="manufacturerId" className="!w-full" label="Manufacturer" placeholder="Select Manufacturer" value={manufacturerName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenManufacturerModal(true)}
                    size={14}
                  />
                }/>
              </div>

              {/* Category */}
              <div className={`flex gap-2 ${errors.categoryId && touched.categoryId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="categoryId" className="!w-full" label="Category" placeholder="Select Category" value={categoryName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenCategoryModal(true)}
                    size={14}
                  />
                }/>
              </div>

              {/* Brand */}
              <div className={`flex gap-2 ${errors.brandId && touched.brandId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="brandId" className="!w-full" label="Brand" placeholder="Select Brand" value={brandName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenBrandModal(true)}
                    size={14}
                  />
                }/>
              </div>

              {/* Supplier */}
              <div className={`flex gap-2 ${errors.supplierId && touched.supplierId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="supplierId" className="!w-full" label="Supplier" placeholder="Select Supplier" value={String(supplierName)} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenSupplierModal(true)}
                    size={14}
                  />
                }/>
              </div>

              {/* Shelf */}
              <div className={`flex gap-2 ${errors.shelfId && touched.shelfId ? "items-center" : "items-end"}`}>
                <FormikInput readonly name="shelfId" className="!w-full" label="Shelf" placeholder="Select Shelf" value={shelfName} endIcon={
                  <SquareArrowOutUpRight
                    onClick={() => setOpenShelfModal(true)}
                    size={14}
                  />
                }/>
              </div>
            </div>

            <div className="flex justify-end mt-4 gap-2 absolute bottom-0 right-0">
              <Button type="button" classes="!bg-transparent !text-black border-1 border-gray-200 px-4 py-1.5">Cancel</Button>
              <Button type="submit" classes="px-4 py-1.5">Save</Button>
            </div>


            {/******************************** Modals and Data Grid ********************************/}
            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10"  title="Select Main Group" open={openMainGroupModal} setOpenModal={setOpenMainGroupModal}>
              <DataGrid 
                disabledActions={{ add:true }} 
                data={mainGroupData} 
                loading={mainGroupLoading} 
                columns={singleColumnTable} 
                selectDisabled={false} 
                selectedItems={values.mainGroupId} 
              setSelectedItems={(val) => {
                  const selectedId = getSingleValue(val as string | string[]);
                  if (!selectedId) return;
                  setFieldValue("mainGroupId", selectedId);
                  setOpenMainGroupModal(false);
                }}
                page={mainGroupPageNumber}
                setPage={setMainGroupPageNumber}
                totalElements={mainGroupTotalElements}
                pageSize={MAIN_GROUP_PAGE_SIZE}
                
                setFilterState={handleMainGroupFilterChange}
                maxHeight="400px"
              />
            </GenericModal>
              

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Sub Group" open={openSubGroupModal} setOpenModal={setOpenSubGroupModal}>
              <DataGrid
                disabledActions={{ add:true }}
                data={subGroupData}
                maxHeight="400px"
                loading={subGroupLoading}
                columns={singleColumnTable}
                selectDisabled={false}
                selectedItems={values.subGroupId}
                setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("subGroupId", selectedId);
                    setOpenSubGroupModal(false);
                  }}
                page={subGroupPageNumber}
                setPage={setSubGroupPageNumber}
                totalElements={subGroupTotalElements}
                pageSize={SUB_GROUP_PAGE_SIZE}
                setFilterState={handleSubGroupSearchFilterChange}
              />
            </GenericModal>

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Manufacturer" open={openManufacturerModal} setOpenModal={setOpenManufacturerModal}>
              <DataGrid
                disabledActions={{ add:true } }
                data={manufacturerData}
                maxHeight="400px"
                loading={manufacturerLoading}
                columns={singleColumnTable}
                selectDisabled={false}
                selectedItems={values.manufacturerId}   
               setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("manufacturerId", selectedId);
                    setOpenManufacturerModal(false);
                  }}
                page={manufacturerPageNumber}
                setPage={setManufacturerPageNumber}
                totalElements={manufacturerTotalElements}
                pageSize={MANUFACTURER_PAGE_SIZE}
                setFilterState={handleManufacturerFilterChange}
               />
            </GenericModal>

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Category" open={openCategoryModal} setOpenModal={setOpenCategoryModal}>
              <DataGrid
                disabledActions={{ add:true } }
                data={categoryData}
                maxHeight="400px"
                loading={categoryLoading}
                columns={singleColumnTable}
                selectDisabled={false}
                selectedItems={values.categoryId}    
               setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("categoryId", selectedId);
                    setOpenCategoryModal(false);
                  }}
                page={categoryPageNumber}
                setPage={setCategoryPageNumber}
                totalElements={categoryTotalElements}
                pageSize={CATEGORY_PAGE_SIZE}
                setFilterState={handleCategoryFilterChange}
               />
            </GenericModal>

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Brand" open={openBrandModal} setOpenModal={setOpenBrandModal}>
              <DataGrid
                disabledActions={{ add:true } }
                data={brandData}
                maxHeight="400px"
                loading={brandLoading}
                columns={singleColumnTable}
                selectDisabled={false}
                selectedItems={values.brandId} 
                 setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("brandId", selectedId);
                    setOpenBrandModal(false);
                  }}
                page={brandPageNumber}
                setPage={setBrandPageNumber}
                totalElements={brandTotalElements}
                pageSize={BRAND_PAGE_SIZE}
                setFilterState={handleBrandFilterChange}
                  />
            </GenericModal>

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg"  classes="!bg-black/10" title="Select Shelf" open={openShelfModal} setOpenModal={setOpenShelfModal}>
              <DataGrid
                disabledActions={{ add:true } }
                data={shelfData}
                rowKeyField="shelfId"
                maxHeight="400px"
                loading={shelfLoading}
                columns={singleColumnTable}
                selectDisabled={false}
                selectedItems={values.shelfId} 
                setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("shelfId", selectedId);
                    setOpenShelfModal(false);
                  }}
                page={shelfPageNumber}
                setPage={setShelfPageNumber}
                totalElements={shelfTotalElements}
                pageSize={SHELF_PAGE_SIZE}
                setFilterState={handleShelfFilterChange}
                  />
            </GenericModal>

            <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Supplier" open={openSupplierModal} setOpenModal={setOpenSupplierModal}>
              <DataGrid
                disabledActions={{ add:true } }
                data={supplierData}
                maxHeight="400px"
                loading={supplierLoading}
                columns={customersTableColumns}
                selectDisabled={false}
                selectedItems={values.supplierId}
                setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    setFieldValue("supplierId", selectedId);
                    setOpenSupplierModal(false);
                  }} 
                page={supplierPageNumber}
                setPage={setSupplierPageNumber}
                totalElements={supplierTotalElements}
                pageSize={CUSTOMER_PAGE_SIZE}
                setFilterState={handleSupplierFilterChange}
              />
            </GenericModal>
          </Form>

          <InternalTabs activeTab={activeTab} setActiveTab={setActiveTab} tabs={stockTabs}/>
        </div>
        )
        }}
        
      </Formik>

      
    </div>
  );
};

export default ProductDefinitionCardCreate;