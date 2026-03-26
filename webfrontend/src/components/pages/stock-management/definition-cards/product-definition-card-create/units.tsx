"use client";
import { EUnitType } from "@/enums/unit-types";
import DataGrid from "@/components/common/data-grid";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import React, { useCallback, useEffect, useMemo, useState } from "react";
import { ISelectedUnit } from "@/types/api/stock-management/product-definition-card";
import { unitTableColumns, unitTableColumnsForProductCreate } from "@/consts/table-columns";
import { getAllUnitsWithPagination, PAGE_SIZE as UNIT_PAGE_SIZE } from "@/services/stock-management/unit-definition-card";

interface IProps {
  selectedUnits: ISelectedUnit[] | [];
  setSelectedUnits: (units: ISelectedUnit[] | []) => void;
  setFieldValue: ( field: string, value: unknown, shouldValidate?: boolean ) => void;
}

const Units = ({ setFieldValue, selectedUnits, setSelectedUnits }: IProps) => {
  const SELECTED_UNITS_PAGE_SIZE = 5;
  const [openModal, setOpenModal] = useState(false);
  const [mainUnitId, setMainUnitId] = useState<string>("");
  const [selectedUnitsInModal, setSelectedUnitsInModal] = useState<string[]>([]);
  const [selectedUnitsPageNumber, setSelectedUnitsPageNumber] = useState(0);

  const [unitData, setUnitData] = useState<IStockItem[]>([]);
  const [unitLoading, setUnitLoading] = useState(false);
  const [unitFilters, setUnitFilters] = useState<IFilter[]>([]);
  const [unitPageNumber, setUnitPageNumber] = useState(0);
  const [unitTotalElements, setUnitTotalElements] = useState(0);

  const fetchUnits = useCallback(
    async (page: number, filters: IFilter[]) => {
      setUnitLoading(true);
      try {
        const { content, page: pageMeta } = await getAllUnitsWithPagination(page, filters);
        setUnitData(content);
        setUnitTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setUnitLoading(false);
      }
    },
    []
  );

  const modalUnits = useMemo(
    () => unitData.filter((unit) => !selectedUnits.some((sel) => sel.unitId === unit.id || sel.id === unit.id)),
    [unitData, selectedUnits]
  );

  const handleUnitFilterChange = useCallback((newFilters: IFilter[]) => {
    setUnitFilters(newFilters);
    setUnitPageNumber(0);
  }, []);

  const handleSelectUnits = () => {
    const newlySelected = modalUnits
      .filter((unit) => selectedUnitsInModal.includes(unit.id))
      .map((unit) => ({
     id: String(unit.id),
        code: unit.code,
        mainUnit: unit.id === mainUnitId,
        unitType: typeof unit.unitType === "string" ? unit.unitType : "",
        type: String(EUnitType[unit.unitType as keyof typeof EUnitType]),
        coefficient: 1,
        grossWeight: 0,
        netWeight: 0,
        capacity: 0,
      }));

    setSelectedUnits([...selectedUnits, ...newlySelected]);
    setOpenModal(false);
    setSelectedUnitsInModal([]);
  };

  const syncSelectedUnits = useCallback(() => {
    if (selectedUnits.length === 0) {
      setMainUnitId("");
    }

    const maxPage = Math.max(Math.ceil(selectedUnits.length / SELECTED_UNITS_PAGE_SIZE) - 1, 0);
    if (selectedUnitsPageNumber > maxPage) {
      setSelectedUnitsPageNumber(maxPage);
    }

    const unitsData = selectedUnits.map((unit) => {
      const currentId = unit.id;
      const isMain = String(currentId) === String(mainUnitId); 

      return {
        unitId: currentId,
        capacity: unit.capacity,
        grossWeight: unit.grossWeight,
        netWeight: unit.netWeight,
        coefficient: unit.coefficient,
        mainUnit: isMain,
      };
    });

    setFieldValue("stockUnits", unitsData);
  }, [selectedUnits, mainUnitId, selectedUnitsPageNumber, setFieldValue]);

  useEffect(() => {
    syncSelectedUnits();
  }, [syncSelectedUnits]);

  useEffect(() => {
    if (!openModal) return;
    fetchUnits(unitPageNumber, unitFilters);
  }, [fetchUnits, unitPageNumber, unitFilters, openModal]);

  useEffect(() => {
    if (!openModal) return;
    setUnitPageNumber(0);
  }, [openModal]);

  const selectedUnitsPageData = useMemo(() => {
    const start = selectedUnitsPageNumber * SELECTED_UNITS_PAGE_SIZE;
    return selectedUnits.slice(start, start + SELECTED_UNITS_PAGE_SIZE);
  }, [selectedUnits, selectedUnitsPageNumber]);

  return (
    <div>
      <DataGrid<ISelectedUnit>
        rowKeyField="id"
        loading={false}
        maxHeight="300px"
        data={selectedUnitsPageData}
        selectDisabled={false}
        page={selectedUnitsPageNumber}
        setPage={setSelectedUnitsPageNumber}
        totalElements={selectedUnits.length}
        pageSize={SELECTED_UNITS_PAGE_SIZE}
        isColumnSearchEnabled
        onAddClick={() => setOpenModal(true)}
        selectedItems={mainUnitId}
        columns={unitTableColumnsForProductCreate}
         setSelectedItems={(data) => {
          const nextMainId = Array.isArray(data) ? data[0] ?? "" : data;
          if (!nextMainId || nextMainId === mainUnitId) return;
          const updatedUnits = selectedUnits.map((unit) => ({
            ...unit,
            mainUnit: unit.id === nextMainId,
          }));
          setMainUnitId(nextMainId);
          setSelectedUnits(updatedUnits);
        }}
      />

      <GenericModal closeOnOverlayClick={false} size="lg" classes="!bg-black/10" title="Select Unit" open={openModal} setOpenModal={setOpenModal} onClick={handleSelectUnits} >
        <DataGrid<IStockItem>
          
          isMultiSelect
          data={modalUnits}
          rowKeyField="id"
          loading={unitLoading}
          maxHeight="400px"
          selectDisabled={false}
          columns={unitTableColumns}
          selectedItems={selectedUnitsInModal}
          page={unitPageNumber}
          setPage={setUnitPageNumber}
          totalElements={unitTotalElements}
          pageSize={UNIT_PAGE_SIZE}
          setFilterState={handleUnitFilterChange}
          setSelectedItems={(items: string | string[]) =>
            setSelectedUnitsInModal(Array.isArray(items) ? items : [items])
          }
        />
      </GenericModal>
    </div>
  );
};

export default Units;