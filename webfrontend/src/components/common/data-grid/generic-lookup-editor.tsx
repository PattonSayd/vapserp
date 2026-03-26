"use client";
import { useEffect } from "react";
import { useTableInstance } from "ka-table";

interface GenericLookupEditorProps {
  rowKeyValue: number | string;
  onOpenModal: (rowId: number) => void;
  column: {
    isEditable?: boolean;
    title?: string;
    key: string | number | symbol;
  };
}

const GenericLookupEditor = ({ column, rowKeyValue, onOpenModal }: GenericLookupEditorProps) => {
  const table = useTableInstance();

  useEffect(() => {
    onOpenModal(rowKeyValue as number);
    table.closeEditor(rowKeyValue, String(column.key));

    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  return null;
};

export default GenericLookupEditor;
