"use client";
import React from "react";
import MenuItem from "./menuItem";
import { createPortal } from "react-dom";
import { Copy, PencilLine, Trash, X } from "lucide-react";
import type { DropdownState } from "@/types/common/data-grid";

interface Props<T> {
  // Accept a ref whose current can be HTMLDivElement or null (as created by useRef<HTMLDivElement | null>(null))
  wrapperRef: React.RefObject<HTMLDivElement | null>;
  dropdown: DropdownState<T>;
  onClose: () => void;
  onUnselect: () => void;
  onEdit?: (row: T) => void;
  onDelete?: (row: T) => void;
  onDuplicate?: (row: T) => void;
}

const RowContextMenu = <T,>({
  wrapperRef,
  dropdown,
  onClose,
  onUnselect,
  onEdit,
  onDelete,
  onDuplicate,
}: Props<T>) => {
  if (!dropdown.visible || !dropdown.rowData || !wrapperRef.current)
    return null;

  const row = dropdown.rowData;

 const menuActions = [
  { key: "edit", icon: <PencilLine size={15} />, label: "Edit", handler: () => onEdit?.(row) },
  { key: "delete", icon: <Trash size={15} />, label: "Delete", handler: () => onDelete?.(row) },
  { key: "duplicate", icon: <Copy size={15} />, label: "Duplicate", handler: () => onDuplicate?.(row) },
  { key: "unselect", icon: <X size={15} />, label: "Unselect", handler: onUnselect },
];


  return createPortal(
    <div
      id="ka-row-dropdown"
      ref={(el) => {
        if (el && dropdown.arrowOffset != null) {
          el.style.setProperty("--arrow-left", `${dropdown.arrowOffset}px`);
        }
      }}
      className="dg-context-menu"
      style={{ position: "absolute", left: dropdown.x, top: dropdown.y }}
      role="menu"
    >
      {menuActions.map(({ key, icon, label, handler }) => (
        <MenuItem
          key={key}
          icon={icon}
          label={label}
          onClick={() => {
            handler();
            onClose();
          }}
        />
      ))}
    </div>,
    // wrapperRef.current is guaranteed non-null by the guard above
    wrapperRef.current
  );
};

export default RowContextMenu;
