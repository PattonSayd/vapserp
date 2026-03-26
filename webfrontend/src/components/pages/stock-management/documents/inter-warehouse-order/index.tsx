import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const InterWarehouseOrder: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="inter-warehouse-order"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default InterWarehouseOrder;
