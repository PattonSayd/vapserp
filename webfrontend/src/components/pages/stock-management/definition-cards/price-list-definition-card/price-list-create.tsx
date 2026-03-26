"use client";
import { SquareArrowOutUpRight } from "lucide-react";
import { useFormikContext } from "formik";
import DataGrid from "@/components/common/data-grid";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikSelect from "@/components/ui/formik/formik-select";
import { useCallback, useEffect, useMemo, useState } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import { priceListDefinitionCardTableColumns } from "@/consts/table-columns";
import { ECalculationType, EIncludeTax, EOperator } from "@/enums/price-type-list";
import { priceListTypeInitialValues } from "@/validations/stock-management/price-list-definition-card";
import { getAllPriceTypesWithPagination, PAGE_SIZE } from "@/services/stock-management/price-list-definition-card";

const PriceListCreate = () => {
  const [openPriceListModal, setOpenPriceListModal] = useState(false);
  const { values, setFieldValue, errors, touched } = useFormikContext<typeof priceListTypeInitialValues>();
  const [priceTypes, setPriceTypes] = useState<IStockItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<IFilter[]>([]);
  const [pageNumber, setPageNumber] = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const fetchPriceTypes = useCallback(
    async (page: number, currentFilters: IFilter[]) => {
      setLoading(true);
      try {
        const { content, page: pageMeta } = await getAllPriceTypesWithPagination(page, currentFilters);
        setPriceTypes(content);
        setTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setLoading(false);
      }
    },
    []
  );

  useEffect(() => {
    if (!openPriceListModal) return;
    fetchPriceTypes(pageNumber, filters);
  }, [fetchPriceTypes, pageNumber, filters, openPriceListModal]);

  useEffect(() => {
    if (!openPriceListModal) return;
    setPageNumber(0);
  }, [openPriceListModal]);

  const handleFilterChange = useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const selectedId = useMemo(() => values.priceType || "", [values.priceType]);

  return (
    <div className="px-6 flex flex-col gap-4">
      <FormikInput name="name" label="Price List Name" placeholder="Enter name" />

      <FormikSelect
        size="xs" name="includeTax" label="Include Tax"
        options={[ { label: "Yes", value: EIncludeTax.YES }, { label: "No", value: EIncludeTax.NO} ]}
      />

      <FormikInput type="datetime-local" label="Available To" name="expirationDate" placeholder="Select expiration date" />

      <FormikSelect size="xs" name="calculationType" label="Setting a price" placeholder="Enter calculation type"
        options={[ { label: "Manual", value: ECalculationType.MANUAL },{ label: "Formula", value: ECalculationType.FORMULA }]}
      />

      {values.calculationType == ECalculationType.FORMULA && (
        <>
          <div className={`flex ${errors.priceType && touched.priceType ? "items-center" : "items-end"} gap-2`}>
            <FormikInput
          value={priceTypes.find((p) => p.id === values.priceType)?.name || ""}
              readonly name="priceType" className="!w-full" label="Price list no in used formula" placeholder="Select product" endIcon={
                <SquareArrowOutUpRight
                  onClick={() => setOpenPriceListModal(true)}
                  size={14}
                />
              }
            />
          </div>

          <FormikSelect
            size="xs"
            name="operatorEnum"
            label="Process"
            options={[
              { label: "+", value: EOperator.ADDITION },
              { label: "-", value: EOperator.SUBTRACTION },
              { label: "*", value: EOperator.MULTIPLICATION },
              { label: "/", value: EOperator.DIVISION },
            ]}
          />

          <FormikInput name="value" label="Value" type="number" />
        </>
      )}

      <GenericModal
        disableSaveBtn
        size="lg"
        classes="!bg-black/10"
        title="Select Price List"
        open={openPriceListModal}
        setOpenModal={setOpenPriceListModal}
        closeOnOverlayClick={false}
      >
        <DataGrid<IStockItem>
          data={priceTypes}
          rowKeyField="id"
          maxHeight="400px"
          loading={loading}
          selectDisabled={false}
          selectedItems={selectedId}
          columns={priceListDefinitionCardTableColumns}
          disabledActions={{ add: true }}
          page={pageNumber}
          setPage={setPageNumber}
          totalElements={totalElements}
          pageSize={PAGE_SIZE}
          isColumnSearchEnabled
          setFilterState={handleFilterChange}
          setSelectedItems={(val) => {
            const id = Array.isArray(val) ? val[0] : val;
            if (!id) return;
            setFieldValue("priceType", id);
            setOpenPriceListModal(false);
          }}
        />
      </GenericModal>
    </div>
  );
};

export default PriceListCreate;
