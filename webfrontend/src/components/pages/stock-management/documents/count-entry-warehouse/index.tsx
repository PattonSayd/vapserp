import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const CountEntryWareHouse: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="warehouse-count-entry"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default CountEntryWareHouse;
