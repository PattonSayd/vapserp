import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const TransferExitWarehouse: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-exit"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default TransferExitWarehouse;
