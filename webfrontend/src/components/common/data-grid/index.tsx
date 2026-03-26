"use client";
import "ka-table";
import "ka-table/style.css";
import { Search, Filter } from "lucide-react";
import ContextMenu from "./context-menu";
import TableActions from "./table-actions";
import { Table, useTable } from "ka-table";
import Input from "@/components/ui/input";
import { IFilter } from "@/types/api/stock-management";
import { EditingMode, ActionType } from "ka-table/enums";
import { useTablePrint } from "@/hooks/print-export/useTablePrint";
import { useTableExport } from "@/hooks/print-export/useTableExport";
import React, { useState, useEffect, useCallback, useRef } from "react";
import { DataGridProps, RowId } from "@/types/api/stock-management/product-definition-card";
import { LOAD_MORE_DATA, ContextMenuAction, TransformedDataItem} from "@/types/common/data-grid";
import Pagination from "@/components/ui/pagination";
import { getNestedValue } from "@/utils/data-utils";

const DataGrid = <T extends Record<string, unknown> & { id: RowId }>({
  data,
  fetchMore,
  fetchAllData,
  onAddClick,
  maxHeight,
  cellEditor,
  childComponents,
  tableTitle,
  onCellEdit,
  selectedItems,
  hasMore = true,
  loading = false,
  setSelectedItems,
  rowKeyField = "id",
  editableColumns = [],
  isMultiSelect = false,
  selectDisabled = true,
  isGroupingEnabled = false,
  columns = [{ key: "name", title: "Name" }],
  disabledActions = { add: false,filter: false,print: false,export: false,expand: false,refresh: false,search: false },
  contextMenuActions = [],
  setFilterState,
  isColumnSearchEnabled = true,
  page, setPage,totalElements,pageSize = 20,siblingCount = 1,
}: DataGridProps<T>) => {
  const [isFullscreen, setIsFullscreen] = useState(false);
  const [hiddenColumns, setHiddenColumns] = useState<Set<string | number>>(new Set());
  const [columnFilters, setColumnFilters] = useState<Map<string | number, string>>(new Map());
  const [columnSearchVisibility, setColumnSearchVisibility] = useState<Map<string | number, boolean>>(new Map());
  const debounceTimeoutRef = useRef<NodeJS.Timeout | null>(null);

  useEffect(() => {
    if (!isFullscreen) return;
    const handleEscape = (e: KeyboardEvent) => {
      if (e.key === "Escape") setIsFullscreen(false);
    };
    document.addEventListener("keydown", handleEscape);
    return () => document.removeEventListener("keydown", handleEscape);
  }, [isFullscreen]);

    useEffect(() => {
    document.body.style.overflow = isFullscreen ? "hidden" : "";
    return () => {
      document.body.style.overflow = "";
    };
  }, [isFullscreen]);


  const [isFullDataLoading, setIsFullDataLoading] = useState(false);  
  const [contextMenu, setContextMenu] = useState({
    visible: false,
    x: 0,
    y: 0,
    rowData: null as T | null,
    rowId: null as RowId | null,
  });
  const { printData } = useTablePrint(columns, tableTitle);
  const { handleExport, CSVDownloadComponent } = useTableExport(columns);

  const transformDataForExport = useCallback((dataToTransform: T[]): TransformedDataItem[] => {
    const columnKeys = new Set(columns.map(col => String(col.key)));
    return dataToTransform.map((item) => {
      const newItem: TransformedDataItem = { ...item };
      if (columnKeys.has('roleName') && !('roleName' in newItem) && 'role' in newItem) {
        const role = newItem.role as { name?: string } | undefined;
        newItem.roleName = role?.name ?? "";
      }
      if (columnKeys.has('status') && !('status' in newItem) && 'isActive' in newItem) {
        newItem.status = newItem.isActive ? "Active" : "InActive";
      }
      return newItem;
    });
  }, [columns]);

  const table = useTable({
    onDispatch: (action) => {
      if (action.type === ActionType.UpdateCellValue) {
        const { rowKeyValue, columnKey, value } = action;
        if (onCellEdit) {
          onCellEdit(rowKeyValue, columnKey, value);
        }
      }
      if (hasMore && action.type === LOAD_MORE_DATA && fetchMore) {
        fetchMore();
      }
    },
  });

  const handleColumnVisibilityToggle = useCallback((columnKey: string | number, isVisible: boolean) => {
    if (!isVisible && isGroupingEnabled) {
      const isGrouped = table.props.groups?.some((g: { columnKey: string | number }) => g.columnKey === columnKey);
    
      if (isGrouped) {
        
        table.dispatch({
          type: ActionType.UngroupColumn,
          columnKey: columnKey,
        });
      }
    }
    
    setHiddenColumns(prev => {
      const newSet = new Set(prev);
      if (isVisible) {
        newSet.delete(columnKey);
      } else {
        newSet.add(columnKey);
      }
      return newSet;
    });
  }, [isGroupingEnabled, table]);

  const handleColumnFilterChange = useCallback((columnKey: string | number, value: string) => {
    setColumnFilters(prev => {
      const newMap = new Map(prev);
      if (value.trim() === "") {
        newMap.delete(columnKey);
      } else {
        newMap.set(columnKey, value);
      }
      return newMap;
    });
  }, []);

  const toggleColumnSearchVisibility = useCallback((columnKey: string | number) => {
    setColumnSearchVisibility((prev) => {
      const newMap = new Map(prev);
      const currentValue = newMap.get(columnKey) ?? false;
      newMap.set(columnKey, !currentValue);
      return newMap;
    });
  }, []);

  const closeColumnSearch = useCallback((columnKey: string | number) => {
    setColumnSearchVisibility((prev) => {
      const newMap = new Map(prev);
      newMap.set(columnKey, false);
      return newMap;
    });
  }, []);

  useEffect(() => {
    if (!isColumnSearchEnabled) return;

    if (setPage) {
      setPage(0);
    }

    if (!setFilterState) return;

    if (debounceTimeoutRef.current) {
      clearTimeout(debounceTimeoutRef.current);
    }

    debounceTimeoutRef.current = setTimeout(() => {
      const filters: IFilter[] = Array.from(columnFilters.entries())
        .filter(([, value]) => value.trim() !== "") 
        .map(([column, value]) => {
          let columnKey = String(column);
          if (columnKey === "barcodes") {
            columnKey = "barcodes.barcode";
          }
          
          return {
            column: columnKey,
            value: value.trim(),
            operator: "LIKE", 
          };
        });


      setFilterState(filters);
    }, 500);

    return () => {
      if (debounceTimeoutRef.current) {
        clearTimeout(debounceTimeoutRef.current);
      }
    };
  }, [columnFilters, setFilterState, isColumnSearchEnabled, setPage]);

  const filteredData = React.useMemo(() => {
    if (!isColumnSearchEnabled || !columnFilters.size || setFilterState) {
      return data;
    }

    return data.filter((row) =>
      Array.from(columnFilters.entries()).every(([columnKey, value]) => {
        if (!value.trim()) return true;
        const cellValue = getNestedValue(row as Record<string, unknown>, String(columnKey));
        return String(cellValue ?? "")
          .toLowerCase()
          .includes(value.trim().toLowerCase());
      })
    );
  }, [columnFilters, data, isColumnSearchEnabled, setFilterState]);

  const computedTotalElements =
    typeof totalElements === "number" && totalElements > 0
      ? totalElements
      : filteredData.length;

  const processedColumns = columns
    .filter((col) => !hiddenColumns.has(col.key as string | number))
    .map((col) => ({ 
      ...col,
      isEditable: editableColumns.includes(col.key as string),
    }));


  useEffect(() => {
    if (!isGroupingEnabled || !table.props.groups) return;
    
    const groupedHiddenColumns = table.props.groups.filter((g: { columnKey: string | number }) => 
      hiddenColumns.has(g.columnKey)
    );
    
    groupedHiddenColumns.forEach((g: { columnKey: string | number }) => {
      table.dispatch({
        type: ActionType.UngroupColumn,
        columnKey: g.columnKey,
      });
    });
  }, [hiddenColumns, isGroupingEnabled, table]);

  const handleRowDoubleClick = useCallback((rowId: string) => {
    if (selectDisabled || isMultiSelect) {
      return;
    }
    setSelectedItems?.(rowId);
  }, [selectDisabled, isMultiSelect, setSelectedItems]);

  const handleRowClick = useCallback((rowId: string) => {
    if (selectDisabled || !isMultiSelect) {
      return;
    }

    const currentSelection = Array.isArray(selectedItems) ? [...selectedItems] : [];
    const newSelection = currentSelection.includes(rowId)
      ? currentSelection.filter((id) => id !== rowId)
      : [...currentSelection, rowId];
    setSelectedItems?.(newSelection);
  }, [selectDisabled, isMultiSelect, selectedItems, setSelectedItems]);


  const handleContextMenu = useCallback((event: React.MouseEvent, rowData: T, rowId: RowId) => {
    if (contextMenuActions.length === 0) {
      return
    }

    if (!selectDisabled) {
      if (isMultiSelect) {
        const currentSelection = Array.isArray(selectedItems) ? [...selectedItems] : [];
        const newSelection = currentSelection.includes(rowId.toString())
          ? currentSelection.filter((id) => id !== rowId.toString())
          : [...currentSelection, rowId.toString()];
        setSelectedItems?.(newSelection);
      } else {
        setSelectedItems?.(rowId.toString());
      }
    }
    
    setContextMenu({
      visible: true,
      x: event.clientX,
      y: event.clientY,
      rowData,
      rowId,
    })
  }, [contextMenuActions.length, selectDisabled, isMultiSelect, selectedItems, setSelectedItems])
  
  const closeContextMenu = useCallback(() => {
    isContextMenuClosingRef.current = true;
    setContextMenu({
      visible: false,
      x: 0,
      y: 0,
      rowData: null,
      rowId: null,
    });
    setTimeout(() => {
      isContextMenuClosingRef.current = false;
    }, 100);
  }, [])

  const getSelectedRowsArray = useCallback(() => {
    if (isMultiSelect) return Array.isArray(selectedItems) ? selectedItems : [];
    return selectedItems ? [selectedItems] : [];
  }, [isMultiSelect, selectedItems]);



  useEffect(() => {
    if (!isGroupingEnabled) return;

    let currentDraggedColumnKey: string | null = null;
    let dropHandled = false;

    const patchKaTableDrag = () => {
      const headers = document.querySelectorAll('.ka-thead-cell[draggable="true"]');
      headers.forEach((header) => {
        const el = header as HTMLElement;
        el.setAttribute('draggable', 'true');
        el.style.cursor = 'move';
        el.style.userSelect = 'none';
        (el.style as unknown as Record<string, string>)['webkitUserDrag'] = 'element';
      });
    };

    const trackDragStart = (e: DragEvent) => {
      const target = e.target as HTMLElement;
      const headerCell = target.closest('.ka-thead-cell') as HTMLElement;
      if (headerCell) {
        const columnId = headerCell.id;
        if (columnId) {
          currentDraggedColumnKey = columnId;
          dropHandled = false;
        }
      }
    };

    const forceAllowDrop = (e: DragEvent) => {
      e.preventDefault();
      if (e.dataTransfer) {
        e.dataTransfer.dropEffect = 'move';
      }
    };

    const handleGroupPanelDrop = (e: DragEvent) => {
      const target = e.target as HTMLElement;
      const groupPanel = target.closest('.ka-group-panel');
    
      if (groupPanel && currentDraggedColumnKey && !dropHandled) {
        dropHandled = true;
        
        const isAlreadyGrouped = table.props.groups?.some(
          (g: { columnKey: string }) => g.columnKey === currentDraggedColumnKey
        );
        
        if (!isAlreadyGrouped) {
          try {
            table.dispatch({
              type: ActionType.GroupColumn,
              columnKey: currentDraggedColumnKey,
            });
          } catch {
    
          }
        }
        
        currentDraggedColumnKey = null;
      }
    };

    const handleDragEnd = () => {
      currentDraggedColumnKey = null;
      dropHandled = false;
    };

    patchKaTableDrag();
    const patchInterval = setInterval(patchKaTableDrag, 500);
    
    document.addEventListener('dragstart', trackDragStart, true);
    document.addEventListener('dragover', forceAllowDrop, true);
    document.addEventListener('drop', handleGroupPanelDrop, false);
    document.addEventListener('dragend', handleDragEnd, false);

    return () => {
      clearInterval(patchInterval);
      document.removeEventListener('dragstart', trackDragStart, true);
      document.removeEventListener('dragover', forceAllowDrop, true);
      document.removeEventListener('drop', handleGroupPanelDrop, false);
      document.removeEventListener('dragend', handleDragEnd, false);
    };
  }, [isGroupingEnabled, table]);

  const tableRef = useRef<HTMLDivElement>(null);

  const executeActionWithAllData = useCallback(
    async (action: (allData: T[]) => void) => {
      if (!fetchAllData) return;
      setIsFullDataLoading(true);
      try {
        const allData = await fetchAllData();
        if (!allData || allData.length === 0) {
          return;
        }
        action(allData);
      } catch (error) {
        console.error( error);
      } finally {
        setIsFullDataLoading(false);
      }
    }, [fetchAllData]
  );

  const handlePrintClick = () => {
    executeActionWithAllData((allData) => {
      const dataToPrint = transformDataForExport(allData);
      printData(dataToPrint);
    });
  };

  const handleExportClick = (format: "pdf" | "csv" | "excel") => {
    executeActionWithAllData((allData) => {
      const dataToExport = transformDataForExport(allData);
      handleExport(format, dataToExport);
    });
  };

  const handleContextMenuRef = useRef(handleContextMenu);
  const handleRowClickRef = useRef(handleRowClick);
  const handleRowDoubleClickRef = useRef(handleRowDoubleClick);
  const dataRef = useRef(data);
  const rowKeyFieldRef = useRef(rowKeyField);
  const setSelectedItemsRef = useRef(setSelectedItems);
  const isMultiSelectRef = useRef(isMultiSelect);
  const isContextMenuClosingRef = useRef(false);
  
  useEffect(() => {
    handleContextMenuRef.current = handleContextMenu;
    handleRowClickRef.current = handleRowClick;
    handleRowDoubleClickRef.current = handleRowDoubleClick;
    dataRef.current = data;
    rowKeyFieldRef.current = rowKeyField;
    setSelectedItemsRef.current = setSelectedItems;
    isMultiSelectRef.current = isMultiSelect;
  }, [handleContextMenu, handleRowClick, handleRowDoubleClick, data, rowKeyField, setSelectedItems, isMultiSelect]);
 
  const isSetupRef = useRef(false);
  const isContextMenuSetupRef = useRef(false);
  

  useEffect(() => {
    if (selectDisabled || isGroupingEnabled) {
      return;
    }
    let cleanup: (() => void) | undefined;
    let timeoutId: NodeJS.Timeout | undefined;
    let attempts = 0;
    
    const setupListeners = () => {
      if (isSetupRef.current) {
        return;
      }    
      attempts++;
      const wrapper = document.querySelector('.ka-table-wrapper');
      if (!wrapper) {
        if (attempts < 10) {
          timeoutId = setTimeout(setupListeners, 100);
        }
        return;
      }
      isSetupRef.current = true;

      const clickHandler = (e: Event) => {
        const mouseEvent = e as MouseEvent;
        const target = mouseEvent.target as HTMLElement;        
        if (isContextMenuClosingRef.current) {
          return;
        }    
        const row = target.closest('.ka-row');
        const rowId = row?.getAttribute('data-row-key');  
        if (rowId) {
          handleRowClickRef.current(rowId);
        } else {
          const inTable = target.closest('.ka-table') || target.closest('.data-grid-container');
          if (!inTable) {
            if (!isMultiSelectRef.current) {
              setSelectedItemsRef.current?.("");
            } else {
              setSelectedItemsRef.current?.([]);
            }
          }
        }
      };

      const dblClickHandler = (e: Event) => {
        const mouseEvent = e as MouseEvent;
        const target = mouseEvent.target as HTMLElement;
        const row = target.closest('.ka-row');
        const rowId = row?.getAttribute('data-row-key');
        if (rowId) {
          handleRowDoubleClickRef.current(rowId);
        }
      };
      document.addEventListener('click', clickHandler as EventListener);
      document.addEventListener('dblclick', dblClickHandler as EventListener);
      cleanup = () => {
        document.removeEventListener('click', clickHandler as EventListener);
        document.removeEventListener('dblclick', dblClickHandler as EventListener);
      };
    };

    setupListeners();
    
    return () => {
      if (cleanup) cleanup();
      if (timeoutId) clearTimeout(timeoutId);
      isSetupRef.current = false;
    };
  }, [selectDisabled, isGroupingEnabled, data.length]);


  useEffect(() => {
    if (contextMenuActions.length === 0) {
      return;
    }

    let cleanup: (() => void) | undefined;
    let timeoutId: NodeJS.Timeout | undefined;
    let attempts = 0;
    
    const setupContextMenu = () => {
      if (isContextMenuSetupRef.current) {
        return;
      }    
      attempts++;
      const wrapper = document.querySelector('.ka-table-wrapper');
      if (!wrapper) {
        if (attempts < 10) {
          timeoutId = setTimeout(setupContextMenu, 100);
        }
        return;
      }
      isContextMenuSetupRef.current = true;

      const contextMenuHandler = (e: Event) => {
        const mouseEvent = e as MouseEvent;
        const target = mouseEvent.target as HTMLElement;
        const row = target.closest('.ka-row');
        const rowId = row?.getAttribute('data-row-key');
        if (!rowId) return;
        const rowData = dataRef.current.find(r => {
          const value = r[rowKeyFieldRef.current];
          return value === rowId || String(value) === rowId || value === Number(rowId);
        });
        if (!rowData) return;
        mouseEvent.preventDefault();
        mouseEvent.stopPropagation();
        handleContextMenuRef.current(mouseEvent as unknown as React.MouseEvent, rowData, rowId);
      }; 

      document.addEventListener('contextmenu', contextMenuHandler as EventListener);
      cleanup = () => {
        document.removeEventListener('contextmenu', contextMenuHandler as EventListener);
      };
    };

    setupContextMenu();
    
    return () => {
      if (cleanup) cleanup();
      if (timeoutId) clearTimeout(timeoutId);
      isContextMenuSetupRef.current = false;
    };
  }, [contextMenuActions.length, data.length]);

  return (
    <div 
      className={`data-grid-container flex flex-col h-fit p-0 ${isFullscreen ? " fullscreen" : ""}`}
      onClick={(e) => e.stopPropagation()}
      onMouseDown={(e) => e.stopPropagation()}
    >
      
      <div className="flex items-end justify-between mb-2">
        {tableTitle && <h2 className="text-lg font-medium">{tableTitle}</h2>}
        <TableActions 
          onExpandClick={() => setIsFullscreen((prev) => !prev)}
          isFullscreen={isFullscreen}
          columns={columns}
          hiddenColumns={hiddenColumns}
          disabledActions={{ ...disabledActions, search: true }}
          onColumnVisibilityChange={handleColumnVisibilityToggle}
          {...{data, onAddClick, onPrintClick: handlePrintClick, onExportClick: handleExportClick,isLoading: isFullDataLoading }} 
        />
        <Pagination
          page={page || 0}
          setPage={setPage || (() => {})}
          totalElements={computedTotalElements}
          pageSize={pageSize}
          siblingCount={siblingCount}
        />
      </div>
      <div ref={tableRef}>
 
        {(data.length > 0 || columnFilters.size > 0 || isColumnSearchEnabled) ? (
          <div>
            <Table
              data={filteredData}
              table={table}
              editingMode={EditingMode.Cell}
              columnReordering={!isGroupingEnabled}
              columnResizing
              columns={processedColumns}
              rowKeyField={rowKeyField as string}
              virtualScrolling={{ enabled: false }}
              selectedRows={getSelectedRowsArray()}
              loading={{ enabled: loading, text: "Loading..." }}
            childComponents={{
              tableWrapper: {
                elementAttributes: () => ({
                  style: { overflowY: "auto", maxHeight: maxHeight || "calc(100vh - 260px)" },
                  className: 'ka-table-wrapper',
                onScroll: (event, { baseFunc, dispatch }) => {
                    baseFunc(event);
                    const el = event.currentTarget;
                    if (el.scrollTop + el.offsetHeight >= el.scrollHeight - 20) {
                      dispatch({ type: LOAD_MORE_DATA });
                    }
                  },
               
              }),
              },
              headCell: {
                elementAttributes: ({ column }) => {
                  return {
                    draggable: isGroupingEnabled ? 'true' : undefined,
                    id: String(column.key),
                  };
                },
                content: ({ column }) => {
                  const columnKey = column.key as string | number;
                  const filterValue = columnFilters.get(columnKey) || "";
                  const isSearchVisible =
                    columnSearchVisibility.get(columnKey) ?? filterValue.trim() !== "";
                  
                  if (isColumnSearchEnabled) {
                    return (
                      <div 
                        className="relative flex items-center justify-center h-full w-full"
                        onClick={(e) => e.stopPropagation()}
                        onMouseDown={(e) => e.stopPropagation()}
                      >
                        <button
                          type="button"
                          className={`column-title-button text-sm font-semibold text-gray-700 flex items-center justify-center gap-1 transition-opacity ${
                            isSearchVisible ? "opacity-0 pointer-events-none" : "opacity-100"
                          }`}
                          onClick={(e) => {
                            e.stopPropagation();
                            toggleColumnSearchVisibility(columnKey);
                          }}
                          onMouseDown={(e) => {
                            e.stopPropagation();
                          }}
                        >
                          <span className="truncate">{column.title || String(column.key)}</span>
                          <Filter size={14} className="text-gray-400 flex-shrink-0" />
                        </button>

                        {isSearchVisible && (
                          <div 
                            className="column-search-overlay absolute inset-0 flex items-center px-2"
                            onClickCapture={(e) => {
                              e.stopPropagation();
                            }}
                            onMouseDownCapture={(e) => {
                              e.stopPropagation();
                            }}
                          >
                            <Input
                              size="xs"
                              placeholder="Axtar..."
                              value={filterValue}
                              onChange={(e) => handleColumnFilterChange(columnKey, e.target.value)}
                              startIcon={<Search size={16} className="text-base-400 flex-shrink-0" />}
                              classes="column-search-input !w-full !h-full !px-0 !py-0 text-sm !bg-transparent !border-0 !rounded-none"
                              autoFocus
                              onClick={(e) => e.stopPropagation()}
                              onFocus={(e) => {
                                e.stopPropagation();
                              }}
                              onMouseDown={(e) => e.stopPropagation()}
                              onBlur={() => {
                                if (!filterValue.trim()) {
                                  closeColumnSearch(columnKey);
                                }
                              }}
                              onKeyDown={(e) => {
                                if (e.key === "Enter") {
                                  e.preventDefault();
                                  closeColumnSearch(columnKey);
                                }
                                if (e.key === "Escape") {
                                  e.preventDefault();
                                  handleColumnFilterChange(columnKey, "");
                                  closeColumnSearch(columnKey);
                                }
                              }}
                            />
                          </div>
                        )}
                      </div>
                    );
                  }
                  
                  return (
                    <div className="flex items-center justify-center h-full">
                      <div className="column-title font-semibold text-sm text-gray-700">
                        {column.title || String(column.key)}
                      </div>
                    </div>
                  );
                },
              },
            dataRow: {
              elementAttributes: ({ rowKeyValue }) => ({
                'data-row-key': rowKeyValue,
                className: `${getSelectedRowsArray().includes(rowKeyValue) ? 'bg-blue-50 border-l-4 border-blue-500' : ''}`,
              }),
            },
       
            cellEditor: cellEditor,
        
            cell: childComponents?.cell,
          }}
            groupPanel={{ 
              enabled: isGroupingEnabled,
              text: "For grouping, drag a column here...",
            }}
          />
          </div>
      ) : (
          <p className="bg-base-50 text-sm p-2">Məlumat yoxdur</p>
        )}
      {isColumnSearchEnabled && filteredData.length === 0 && columnFilters.size > 0 && !loading && (
        <div className="mt-4 text-center text-sm text-white bg-base-300 py-2 px-4 rounded">
          Axtarış üzrə nəticə tapılmadı
        </div>
      )}
      </div>
      {CSVDownloadComponent}

      {contextMenu.rowData && contextMenu.rowId && (
        <ContextMenu<T>
          visible={contextMenu.visible}
          x={contextMenu.x}
          y={contextMenu.y}
          actions={contextMenuActions as ContextMenuAction<Record<string, unknown>>[]}
          rowData={contextMenu.rowData}
          rowId={contextMenu.rowId}
          onClose={closeContextMenu}
        />
      )}
    </div>
  );
};

export default DataGrid;