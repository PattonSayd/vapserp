import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const InterWarehouseTransfer: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-transfer"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default InterWarehouseTransfer;
