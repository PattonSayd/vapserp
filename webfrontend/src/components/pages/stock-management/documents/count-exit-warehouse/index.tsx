import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const CountExitWarehouse: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-count-exit"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default CountExitWarehouse;
