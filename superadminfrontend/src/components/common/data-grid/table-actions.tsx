"use client";
import SearchInput from "./search-input";
import Button from "@/components/ui/button";
import ActionButtons from "./action-buttons";
import { useCallback, useMemo, useState, useEffect, useRef } from "react";
import { ActionButton, TableActionsProps } from "@/types/hooks/data-grid";
import { ListFilter, Printer, RotateCw, Plus, Expand, Minimize, Download, Settings } from "lucide-react";

const TableActions = ({
  placeholder = "Search...",
  onAddClick,
  onFilterClick,
  onPrintClick,
  onExportClick,
  onExpandClick,
  onRefreshClick,
  onSearch,
  isFullscreen,
  disabledActions = {},
  columns = [],
  hiddenColumns = new Set(),
  onColumnVisibilityChange,
}: TableActionsProps) => {
  const [searchValue, setSearchValue] = useState("");
  const [isExportMenuOpen, setIsExportMenuOpen] = useState(false);
  const [isColumnMenuOpen, setIsColumnMenuOpen] = useState(false);
  const menuRef = useRef<HTMLDivElement>(null);
  const columnMenuRef = useRef<HTMLDivElement>(null);

  const handleSearchChange = useCallback(
    (val: string) => {
      setSearchValue(val);
      onSearch?.(val);
    },
    [onSearch]
  );

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (menuRef.current && !menuRef.current.contains(event.target as Node)) {
        setIsExportMenuOpen(false);
      }
      if (
        columnMenuRef.current &&
        !columnMenuRef.current.contains(event.target as Node)
      ) {
        setIsColumnMenuOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const actionButtons: ActionButton[] = useMemo(
    () => [
      {
        icon: <Plus size={13} />,
        onClick: onAddClick,
        disabled: disabledActions.add,
        label: "Add",
      },
      {
        icon: <ListFilter size={13} />,
        onClick: onFilterClick,
        disabled: disabledActions.filter,
        label: "Filter",
      },
      {
        icon: <Printer size={13} />,
        onClick: onPrintClick,
        disabled: disabledActions.print,
        label: "Print",
      },
      {
        icon: <Download size={13} />,
        onClick: () => setIsExportMenuOpen((prev) => !prev),
        disabled: disabledActions.export,
        label: "Export",
      },
      {
        icon: isFullscreen ? <Minimize size={13} /> : <Expand size={13} />,
        onClick: onExpandClick,
        disabled: disabledActions.expand,
        label: isFullscreen ? "Minimize" : "Expand",
      },
      {
        icon: <Settings size={13} />,
        onClick: () => setIsColumnMenuOpen((prev) => !prev),
        disabled: disabledActions.columnVisibility,
        label: "Column Settings",
      },
      {
        icon: <RotateCw size={13} />,
        onClick: onRefreshClick,
        disabled: disabledActions.refresh,
        label: "Refresh",
      },
    ],
    [
      onAddClick,
      onFilterClick,
      onPrintClick,
      onExpandClick,
      onRefreshClick,
      isFullscreen,
      disabledActions,
    ]
  );

  return (
    <div className="flex items-center justify-between relative">
      <div className="flex items-center gap-2">
        {!disabledActions.search && (
          <SearchInput
            value={searchValue}
            placeholder={placeholder}
            onChange={handleSearchChange}
          />
        )}
        <ActionButtons buttons={actionButtons} />
      </div>
      {isExportMenuOpen && (
        <div
          ref={menuRef}
          className="absolute right-0 top-12 w-40 bg-white border border-gray-300 rounded-md shadow-lg z-[1100]"
        >
          <Button
            onClick={() => {
              onExportClick?.("pdf");
              setIsExportMenuOpen(false);
            }}
            classes="!bg-white !block !w-full !text-left !px-4 !py-2 !text-sm !text-gray-700 hover:!bg-gray-100"
          >
            Export PDF
          </Button>
          <Button
            onClick={() => {
              onExportClick?.("csv");
              setIsExportMenuOpen(false);
            }}
            classes="!bg-white !block !w-full !text-left !px-4 !py-2 !text-sm !text-gray-700 hover:!bg-gray-100"
          >
            Export CSV
          </Button>
          <Button
            onClick={() => {
              onExportClick?.("excel");
              setIsExportMenuOpen(false);
            }}
            classes="!bg-white !block !w-full !text-left !px-4 !py-2 !text-sm !text-gray-700 hover:!bg-gray-100"
          >
            Export Excel
          </Button>
        </div>
      )}

      {isColumnMenuOpen && columns.length > 0 && (
        <div
          ref={columnMenuRef}
          className="absolute right-0 translate-x-20 top-8 min-w-50 bg-white border border-gray-300 rounded-md shadow-lg z-[1100] max-h-90 overflow-y-auto"
        >
          <div className="px-3 py-2 border-b border-gray-200 font-semibold text-xs text-gray-700 sticky top-0 bg-white">
            Column Visibility
          </div>
          <div className="grid grid-cols-1 p-2 gap-2">
            {columns.map((column) => {
              const isVisible = !hiddenColumns.has(
                column.key as string | number
              );
              return (
                <label
                  htmlFor={String(column.title)}
                  key={String(column.key)}
                  className="flex items-center gap-1 p-1 hover:bg-base-50 cursor-pointer"
                >
                  <input
                    id={String(column.title)}
                    type="checkbox"
                    checked={isVisible}
                    onChange={(e) => {
                      onColumnVisibilityChange?.(
                        column.key as string | number,
                        e.target.checked
                      );
                    }}
                    className="cursor-pointer accent-base-500"
                  />
                  <span className="text-xs text-gray-700">
                    {column.title || String(column.key)}
                  </span>
                </label>
              );
            })}
          </div>
        </div>
      )}
    </div>
  );
};

export default TableActions;
