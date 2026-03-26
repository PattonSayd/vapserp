import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const InterWarehouseShipping: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-shipping"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default InterWarehouseShipping;
