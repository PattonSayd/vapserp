"use client";

import { ActionType } from "ka-table";
import { useEffect, useState, RefObject, useCallback } from "react";
import type { DropdownState } from "@/types/common/data-grid";

interface Params<T extends { id: number | string }> {
  data: T[];
  tableWrapperRef: RefObject<HTMLDivElement>;
  dispatch: (action: {
    type: ActionType;
    rowKeyValue?: string | number;
  }) => void;
  selectedRows?: (string | number)[];
  setCurrentRowIndex: (idx: number) => void;
  scrollRowIntoView: (rowId: number | string) => void;
  onCloseRequested?: () => void;
}

export function useContextMenu<T extends { id: number | string }>({
  data,
  tableWrapperRef,
  selectedRows,
  dispatch,
  setCurrentRowIndex,
  scrollRowIntoView,
  onCloseRequested,
}: Params<T>) {
  const [dropdown, setDropdown] = useState<DropdownState<T>>({
    visible: false,
    x: 0,
    y: 0,
    rowData: null,
  });

  const selectRow = useCallback(
    (rowId: number | string) => {
      if (!selectedRows?.includes(rowId)) {
        dispatch({ type: ActionType.SelectSingleRow, rowKeyValue: rowId });
        setCurrentRowIndex(data.findIndex((d) => d.id === rowId));
      }
      requestAnimationFrame(() => scrollRowIntoView(rowId));
    },
    [data, selectedRows, dispatch, setCurrentRowIndex, scrollRowIntoView]
  );

  useEffect(() => {
    const wrapper = tableWrapperRef.current;
    if (!wrapper) return;

    const handleContextMenu = (e: MouseEvent) => {
      const tr = (e.target as HTMLElement).closest<HTMLElement>(
        "tr[data-row-id], tr[data-row-key]"
      );
      if (!tr) return;

      e.preventDefault();

      const rowIdAttr = tr.dataset.rowId ?? tr.dataset.rowKey;
      if (!rowIdAttr) return;

      const rowId = /^\d+$/.test(rowIdAttr) ? Number(rowIdAttr) : rowIdAttr;
      const rowData = data.find((r) => r.id === rowId);
      if (!rowData) return;

      selectRow(rowId);

      const rect = wrapper.getBoundingClientRect();
      setDropdown({
        visible: true,
        x: wrapper.scrollLeft + (e.clientX - rect.left),
        y: wrapper.scrollTop + (e.clientY - rect.top),
        rowData,
        repositioned: false,
        arrowOffset: 16,
      });
    };

    wrapper.addEventListener("contextmenu", handleContextMenu);
    return () => wrapper.removeEventListener("contextmenu", handleContextMenu);
  }, [data, selectRow, tableWrapperRef]);

  useEffect(() => {
    if (!dropdown.visible) return;

    const closeMenu = () =>
      setDropdown((d) => ({ ...d, visible: false, rowData: null }));

    const handleOutsideClick = (e: MouseEvent) => {
      const menu = document.getElementById("ka-row-dropdown");
      if (menu && !menu.contains(e.target as Node)) closeMenu();
    };

    const handleEsc = (e: KeyboardEvent) => e.key === "Escape" && closeMenu();

    window.addEventListener("mousedown", handleOutsideClick);
    window.addEventListener("keydown", handleEsc);
    window.addEventListener("close-row-menu", closeMenu);

    return () => {
      window.removeEventListener("mousedown", handleOutsideClick);
      window.removeEventListener("keydown", handleEsc);
      window.removeEventListener("close-row-menu", closeMenu);
    };
  }, [dropdown.visible]);

  useEffect(() => {
    if (!dropdown.visible || dropdown.repositioned) return;
    const wrapper = tableWrapperRef.current;
    const menu = document.getElementById("ka-row-dropdown");
    if (!wrapper || !menu) return;

    const menuRect = menu.getBoundingClientRect();
    const maxX = wrapper.scrollWidth - menuRect.width - 4;
    const maxY = wrapper.scrollHeight - menuRect.height - 4;

    const x = Math.max(4, Math.min(dropdown.x, maxX));
    const y = Math.max(4, Math.min(dropdown.y, maxY));
    const arrowOffset = Math.max(
      12,
      Math.min(menuRect.width - 28, dropdown.x - x)
    );

    setDropdown((d) => ({ ...d, x, y, arrowOffset, repositioned: true }));
  }, [dropdown, tableWrapperRef]);

  useEffect(() => {
    onCloseRequested?.();
  }, [onCloseRequested]);

  return { dropdown, setDropdown };
}
