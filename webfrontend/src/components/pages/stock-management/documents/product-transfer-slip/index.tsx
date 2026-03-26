import React from "react";
import Document from "@/components/document";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";

const ProductTransferSlip: React.FC = () => {
  return (
    <Document<IBaseDocument>
      document="product-transfer-slip"
      columns={warehouseEntryTableColumns}
    />
  );
};

export default ProductTransferSlip;
