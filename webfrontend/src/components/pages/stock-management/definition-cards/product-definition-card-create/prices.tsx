import { toast } from "react-toastify";
import { SquareArrowOutUpRight } from "lucide-react";
import DataGrid from "@/components/common/data-grid";
import { ECalculationType } from "@/enums/price-type-list";
import FormModal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import { currencyOptions, unitOptions } from "@/utils/create-options";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllCurrencies } from "@/services/stock-management/currency";
import React, { useCallback, useEffect, useMemo, useState } from "react";
import { priceListDefinitionCardTableColumns } from "@/consts/table-columns";
import { ICreatePriceForStock, ICreatePricePropsForStock, ISelectedPrice } from "@/types/api/stock-management/product-definition-card";
import { getAllPriceTypesWithPagination, PAGE_SIZE as PRICE_TYPE_PAGE_SIZE } from "@/services/stock-management/price-list-definition-card";
import { priceCreateInitialValuesForStock, priceCreateValidationSchemaForStock } from "@/validations/stock-management/product-definition-card";

const SELECTED_PRICES_PAGE_SIZE = 5;

const getSingleValue = (val: string | string[]) => {
  if (Array.isArray(val)) {
    return val[0] || "";
  }
  return val || "";
};

const Prices = ({ selectedPrices, selectedUnits, setSelectedPrices, setFieldValue }: ICreatePricePropsForStock) => {
  const [openModal, setOpenModal] = useState(false);
  const [isSelectedManual, setIsSelectedManual] = useState(false);
  const [openPriceTypeModal, setOpenPriceTypeModal] = useState(false);
  const [selectedPricesPage, setSelectedPricesPage] = useState(0);

  const { data: currencyData } = useInfiniteFetch<IStockItem>({ fetcher: getAllCurrencies, pageSize: 30 });
  const [priceTypeData, setPriceTypeData] = useState<IStockItem[]>([]);
  const [priceTypeLoading, setPriceTypeLoading] = useState(false);
  const [priceTypeFilters, setPriceTypeFilters] = useState<IFilter[]>([]);
  const [priceTypePageNumber, setPriceTypePageNumber] = useState(0);
  const [priceTypeTotalElements, setPriceTypeTotalElements] = useState(0);

  const fetchPriceTypes = useCallback(
    async (page: number, filters: IFilter[]) => {
      setPriceTypeLoading(true);
      try {
        const { content, page: pageMeta } = await getAllPriceTypesWithPagination(page, filters);
        setPriceTypeData(content);
        setPriceTypeTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setPriceTypeLoading(false);
      }
    },
    []
  );

  const handlePriceTypeFilterChange = useCallback((newFilters: IFilter[]) => {
    setPriceTypeFilters(newFilters);
    setPriceTypePageNumber(0);
  }, []);

  useEffect(() => {
    fetchPriceTypes(priceTypePageNumber, priceTypeFilters);
  }, [fetchPriceTypes, priceTypePageNumber, priceTypeFilters]);

  const syncSelectedPrices = useCallback(() => {
    const maxPage = Math.max(Math.ceil(selectedPrices.length / SELECTED_PRICES_PAGE_SIZE) - 1, 0);
    if (selectedPricesPage > maxPage) {
      setSelectedPricesPage(maxPage);
    }

    const data = selectedPrices.map((price) => ({
      unitId: price.unitId,
      price:  price.price || null,
      currencyId: price.currencyId,
      priceTypeId: price.priceTypeId,
    }));

    setFieldValue("prices", data);
  }, [selectedPrices, selectedPricesPage, setFieldValue]);

  useEffect(() => {
    syncSelectedPrices();
  }, [syncSelectedPrices]);

  const selectedPricesPageData = useMemo(() => {
    const start = selectedPricesPage * SELECTED_PRICES_PAGE_SIZE;
    return selectedPrices.slice(start, start + SELECTED_PRICES_PAGE_SIZE);
  }, [selectedPrices, selectedPricesPage]);

  return (
    <div>
      <DataGrid<ISelectedPrice>
        rowKeyField="id"
        loading={false}
        maxHeight="300px"
        data={selectedPricesPageData.map((price, idx) => ({ ...price, id: idx }))}
        onAddClick={() => setOpenModal(true)}
        columns={[
          { key: "priceTypeName", title: "Price List Name" },
          { key: "unitName", title: "Price List Unit " },
          { key: "price", title: "Price" },
          { key: "currencyName", title: "Currency" },
        ]}
        page={selectedPricesPage}
        setPage={setSelectedPricesPage}
        totalElements={selectedPrices.length}
        pageSize={SELECTED_PRICES_PAGE_SIZE}
        isColumnSearchEnabled
      />

      <FormModal
        open={openModal}
        title="Create Price"
        setOpenModal={setOpenModal}
        initialValues={priceCreateInitialValuesForStock}
        validationSchema={priceCreateValidationSchemaForStock}
        onSubmit={async (values) => {
          const data: ICreatePriceForStock = { ...values };
          
          data.unitName = selectedUnits.find((u) => u.id === values.unitId)?.code || "";
          data.currencyName = currencyData.find((c) => c.id === values.currencyId)?.name || "";
          data.priceTypeName = priceTypeData.find((p) => p.id === values.priceTypeId)?.name || "";

          if ( setSelectedPrices && !selectedPrices.some( (p) => p.priceTypeId === data.priceTypeId && p.unitId === data.unitId && p.currencyId === data.currencyId && p.price === data.price ) ) {
            if (!isSelectedManual) {
              data.price = ""
            }
            setSelectedPrices([...selectedPrices, data]);
            setOpenModal(false);
          } else {
            toast.error("This price already exists.");
          }
        }}
      >
        {({ values, setFieldValue }) => {
          const priceName = priceTypeData.find((p) => p.id === values.priceTypeId)?.name || "";
          return (
            <div className="flex flex-col gap-4 px-6">
              <FormikInput readonly name="priceTypeId" className="!w-full" label="Price Type" placeholder="Select Price Type" value={priceName} endIcon={
                <SquareArrowOutUpRight
                  onClick={() => setOpenPriceTypeModal(true)}
                  size={14}
                />
              }/>

              <FormikSelect size="xs" name="unitId" label="Unit" options={unitOptions(selectedUnits)} />
              <FormikSelect size="xs" name="currencyId" label="Currency" options={currencyOptions(currencyData)} />

              {isSelectedManual && ( <FormikInput name="price" label="Price" placeholder="Enter Price" type="number" /> )}

              <GenericModal closeOnOverlayClick={false} disableSaveBtn size="lg" classes="!bg-black/10" title="Select Price Type" open={openPriceTypeModal} setOpenModal={setOpenPriceTypeModal} >
                <DataGrid
                  disabledActions={{ add: true }}
                  maxHeight="400px"
                  data={priceTypeData}
                  selectDisabled={false}
                  loading={priceTypeLoading}
                  columns={priceListDefinitionCardTableColumns}
                  selectedItems={values.priceTypeId}
                  page={priceTypePageNumber}
                  setPage={setPriceTypePageNumber}
                  totalElements={priceTypeTotalElements}
                  pageSize={PRICE_TYPE_PAGE_SIZE}
                  isColumnSearchEnabled
                  setFilterState={handlePriceTypeFilterChange}
                  setSelectedItems={(val) => {
                    const selectedId = getSingleValue(val as string | string[]);
                    if (!selectedId) return;
                    if (setFieldValue) {
                      setFieldValue("priceTypeId", selectedId);
                      setOpenPriceTypeModal(false);
                    }

                    setIsSelectedManual(
                      priceTypeData.find((p) => p.id === selectedId)
                        ?.calculationType ===
                        ECalculationType[ECalculationType.MANUAL]
                    );
                  }}                />
              </GenericModal>
            </div>
          );
        }}
      </FormModal>
    </div>
  );
};

export default Prices;