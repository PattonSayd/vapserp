"use client";
import React from "react";
import PriceListCreate from "./price-list-create";
import DataGrid from "@/components/common/data-grid";
import { ECalculationType } from "@/enums/price-type-list";
import FormModal from "@/components/common/modal/form-modal";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import { priceListDefinitionCardTableColumns } from "@/consts/table-columns";
import { ICreatePriceListPayload, IPriceListDefinitionCard } from "@/types/api/stock-management/price-list-definition-card";
import { priceListTypeInitialValues, priceListTypeValidationSchema } from "@/validations/stock-management/price-list-definition-card";
import { createNewPriceType, getAllPriceTypesWithPagination, PAGE_SIZE } from "@/services/stock-management/price-list-definition-card";

const PriceDefinitionCard: React.FC = () => {
  const [openModal, setOpenModal] = React.useState(false);
  const [priceTypes, setPriceTypes] = React.useState<IStockItem[]>([]);
  const [loading, setLoading] = React.useState(false);
  const [filters, setFilters] = React.useState<IFilter[]>([]);
  const [totalElements, setTotalElements] = React.useState(0);
  const [pageNumber, setPageNumber] = React.useState(0);

  const fetchPriceTypes = React.useCallback(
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

  React.useEffect(() => {
    fetchPriceTypes(pageNumber, filters);
  }, [fetchPriceTypes, pageNumber, filters]);

  const handleFilterChange = React.useCallback((newFilters: IFilter[]) => {
    setFilters(newFilters);
    setPageNumber(0);
  }, []);

  const handleSubmit = async (values: IPriceListDefinitionCard) => {
    const isFormula =
      Number(values.calculationType) === ECalculationType.FORMULA;

    const payload: ICreatePriceListPayload = {
      name: values.name ?? null,
      includeTax: !!Number(values.includeTax),
      calculationType: Number(values.calculationType) ?? null,
      expirationDate: values.expirationDate && values.expirationDate !== "" ? new Date(values.expirationDate).toISOString() : null,
      expression: isFormula
        ? {
            ctPriceTypeId: values.priceType || null,
            operatorEnum: values.operatorEnum ?? null,
            value: values.value ?? null,
          }
        : null,
    };


    const result = await createNewPriceType(payload);
    if (result.success) {
      setOpenModal(false);
      setPageNumber(0);
      fetchPriceTypes(0, filters);
    }
  };

  return (
    <div>
      <DataGrid<IStockItem>
        data={priceTypes}
        rowKeyField="id"
        loading={loading}
        onAddClick={() => setOpenModal(true)}
        columns={priceListDefinitionCardTableColumns}
        page={pageNumber}
        pageSize={PAGE_SIZE}
        totalElements={totalElements}
        setPage={setPageNumber}
        isColumnSearchEnabled
        setFilterState={handleFilterChange}
      />

      <FormModal<IPriceListDefinitionCard>
        open={openModal}
        setOpenModal={setOpenModal}
        title="Add Price List"
        onSubmit={handleSubmit}
        initialValues={priceListTypeInitialValues}
        validationSchema={priceListTypeValidationSchema}
      >
        {() => <PriceListCreate />}
      </FormModal>
    </div>
  );
};

export default PriceDefinitionCard;
