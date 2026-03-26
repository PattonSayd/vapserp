import { toast } from "react-toastify";
import DataGrid from "@/components/common/data-grid";
import Checkbox from "@/components/ui/check-box/check-box";
import React, { useCallback, useMemo, useState } from "react";
import { IFilter, IStockItem } from "@/types/api/stock-management";
import GenericModal from "@/components/common/modal/generic-modal";
import { singleColumnTable, warehouseParametersTableColumns } from "@/consts/table-columns";
import { IWarehouseParameter, WarehouseParametersProps } from "@/types/api/stock-management/product-definition-card";
import { getAllWarehousesWithPagination, PAGE_SIZE as WAREHOUSE_PAGE_SIZE } from "@/services/stock-management/warehouse-definition-card";

const SELECTED_WAREHOUSE_PAGE_SIZE = 5;

const getSingleValue = (val: string | string[]) => {
  if (Array.isArray(val)) {
    return val[0] || "";
  }
  return val || "";
};

const WarehouseParameters: React.FC<WarehouseParametersProps> = ({ selectedWarehouseParameters,setSelectedWarehouseParameters,}) => {
  const [openWarehouseModal, setOpenWarehouseModal] = useState(false);
  const [selectedWarehousePage, setSelectedWarehousePage] = useState(0);
  const [warehousesData, setWarehousesData] = useState<IStockItem[]>([]);
  const [warehouseLoading, setWarehouseLoading] = useState(false);
  const [warehouseFilters, setWarehouseFilters] = useState<IFilter[]>([]);
  const [warehousePageNumber, setWarehousePageNumber] = useState(0);
  const [warehouseTotalElements, setWarehouseTotalElements] = useState(0);

  const fetchWarehouses = useCallback(
    async (page: number, filters: IFilter[]) => {
      setWarehouseLoading(true);
      try {
        const { content, page: pageMeta } = await getAllWarehousesWithPagination(page, filters);
        setWarehousesData(content);
        setWarehouseTotalElements(pageMeta?.totalElements || 0);
      } finally {
        setWarehouseLoading(false);
      }
    },
    []
  );

  React.useEffect(() => {
    if (!openWarehouseModal) return;
    fetchWarehouses(warehousePageNumber, warehouseFilters);
  }, [fetchWarehouses, warehousePageNumber, warehouseFilters, openWarehouseModal]);

  React.useEffect(() => {
    if (!openWarehouseModal) return;
    setWarehousePageNumber(0);
  }, [openWarehouseModal]);

  const handleWarehouseFilterChange = useCallback((newFilters: IFilter[]) => {
    setWarehouseFilters(newFilters);
    setWarehousePageNumber(0);
  }, []);

  const availableWarehouses = useMemo(
    () => warehousesData.filter((warehouse) => !selectedWarehouseParameters.some((param) => param.warehouseId === warehouse.id)),
    [warehousesData, selectedWarehouseParameters]
  );

  const handleSelectWarehouse = (warehouseId: string) => {
    const warehouse = availableWarehouses.find((w) => w.id === warehouseId);
    if (!warehouse) {
      toast.error("Warehouse not found");
      setOpenWarehouseModal(false);
      return;
    }
    const existingWarehouse = selectedWarehouseParameters.find((param) => param.warehouseId === warehouseId);
    if (existingWarehouse) {
      toast.warning(`"${warehouse.name}" warehouse is already added to the list`);
      setOpenWarehouseModal(false);
      return;
    }

    const newParameter: IWarehouseParameter = {
      id: `param-${Date.now()}`,
      lineNumber: selectedWarehouseParameters.length + 1,
      warehouseId: warehouse.id,
      warehouseName: warehouse.name,
      minLevel: 0,
      maxLevel: 0,
      availableOrder: true,
      availableSale: true,
      availableBuy: true,
      availableReturn: true,
    };
    setSelectedWarehouseParameters([...selectedWarehouseParameters, newParameter]);
    toast.success(`"${warehouse.name}" warehouse added successfully`);
    setOpenWarehouseModal(false);
  };

  const handleCellEdit = (rowId: string | number, columnKey: string, newValue: string) => {
    const updatedParams = selectedWarehouseParameters.map((param: IWarehouseParameter) => {
      if (param.id !== rowId) return param;
      let processedValue: string | number | boolean = newValue;
      if (columnKey === "minLevel" || columnKey === "maxLevel") {
        processedValue = parseInt(newValue) || 0;
        if (columnKey === "minLevel" && processedValue > param.maxLevel) {
          toast.error("Minimum level cannot be greater than maximum level");
          return param;
        }
        if (columnKey === "maxLevel" && processedValue < param.minLevel) {
          toast.error("Maximum level cannot be less than minimum level");
          return param;
        }
      } 
      else if (["availableOrder", "availableSale", "availableBuy", "availableReturn"].includes(columnKey)) {
        processedValue = newValue === "true";
      }
      return { ...param, [columnKey]: processedValue } as IWarehouseParameter;
    });
    setSelectedWarehouseParameters(updatedParams);
  };


  React.useEffect(() => {
    const maxPage = Math.max(Math.ceil(selectedWarehouseParameters.length / SELECTED_WAREHOUSE_PAGE_SIZE) - 1, 0);
    if (selectedWarehousePage > maxPage) {
      setSelectedWarehousePage(maxPage);
    }
  }, [selectedWarehouseParameters.length, selectedWarehousePage]);

  const selectedWarehousePageData = useMemo(() => {
    const start = selectedWarehousePage * SELECTED_WAREHOUSE_PAGE_SIZE;
    return selectedWarehouseParameters.slice(start, start + SELECTED_WAREHOUSE_PAGE_SIZE);
  }, [selectedWarehouseParameters, selectedWarehousePage]);

  return (
    <div className="mt-7">
      <DataGrid
        rowKeyField="id"
        data={selectedWarehousePageData}
        onAddClick={() => setOpenWarehouseModal(true)}
        columns={warehouseParametersTableColumns}
        editableColumns={["minLevel", "maxLevel", "availableOrder", "availableSale", "availableBuy", "availableReturn"]}
        onCellEdit={handleCellEdit}
        cellEditor={{
          content: (props) => {
            switch (props.column.key) {
              case "availableOrder":
              case "availableSale":
              case "availableBuy":
              case "availableReturn":
                return ( <Checkbox  checked={props.rowData[props.column.key] as boolean} onChange={(checked) => {handleCellEdit(props.rowKeyValue, props.column.key as string, checked.toString());}} IconSize="sm" classes="!m-0" boxClassName="!border-base-400"/>);
              case "minLevel":
              case "maxLevel":
                return (
                  <input type="number" value={props.rowData[props.column.key] as number} onChange={(e) => {  handleCellEdit(props.rowKeyValue, props.column.key as string, (parseInt(e.target.value) || 0).toString()); }} className="input input-bordered input-sm w-full" min="0"/> );
              default:
                return null;
            }
          },
        }}
        childComponents={{
          cell: {
            content: (props) => {
              const { column, rowData, rowKeyValue } = props;
              if (column.key === "availableOrder" || column.key === "availableSale" || 
                  column.key === "availableBuy" || column.key === "availableReturn") {
                return ( <Checkbox checked={rowData[column.key] as boolean} onChange={(checked) => {  handleCellEdit(rowKeyValue, column.key as string, checked.toString()); }} IconSize="sm" classes="!m-0" boxClassName="!border-base-400"/> );
              }       
              if (column.key === "minLevel" || column.key === "maxLevel") {return undefined; }
              return <span>{String(rowData[column.key])}</span>;
            }
          }
        }}
        page={selectedWarehousePage}
        setPage={setSelectedWarehousePage}
        totalElements={selectedWarehouseParameters.length}
        pageSize={SELECTED_WAREHOUSE_PAGE_SIZE}
        isColumnSearchEnabled
      />
      <GenericModal closeOnOverlayClick={false} size="lg" classes="!bg-black/10" title="Select Warehouse"  open={openWarehouseModal} setOpenModal={setOpenWarehouseModal} disableSaveBtn >
        <DataGrid
          maxHeight="400px"
          data={availableWarehouses}
          selectDisabled={false}
          loading={warehouseLoading}
          disabledActions={{ add: true }}
          columns={singleColumnTable}
          selectedItems=""
          page={warehousePageNumber}
          setPage={setWarehousePageNumber}
          totalElements={warehouseTotalElements}
          pageSize={WAREHOUSE_PAGE_SIZE}
          isColumnSearchEnabled
          setFilterState={handleWarehouseFilterChange}
          setSelectedItems={(val) => {
            const selectedId = getSingleValue(val as string | string[]);
            if (!selectedId) return;
            handleSelectWarehouse(selectedId);
          }}
        />
      </GenericModal>
    </div>
  );
};

export default WarehouseParameters;