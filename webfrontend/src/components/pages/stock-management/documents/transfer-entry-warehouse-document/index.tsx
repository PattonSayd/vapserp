import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";


const TransferEntryWarehouseDocument: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-entry"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default TransferEntryWarehouseDocument;
