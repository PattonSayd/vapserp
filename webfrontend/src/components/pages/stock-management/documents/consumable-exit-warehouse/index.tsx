import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const ConsumableExitWarehouse: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-consumable-exit"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default ConsumableExitWarehouse;
