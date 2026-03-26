import React, { useEffect, useState } from "react";
import { EStockDocumentTYPE } from "@/enums/stock";
import DataGrid from "@/components/common/data-grid";
import { IBaseDocument } from "@/types/api/document";
import { warehouseEntryTableColumns } from "@/consts/table-columns";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllWarehouseEntries, getWareHouseTransferById, PAGE_SIZE } from "@/services/documents/transfer-entry-warehouse-document";

interface IProps {
  setOpenAllDocumentsModal: (open: boolean) => void;
  onselect?: (document:IBaseDocument) => void;
}

const ExistingDocumentModal = ({setOpenAllDocumentsModal,onselect}:IProps) => {
  const { data, loading, fetchMore } =
    useInfiniteFetch<IBaseDocument>({
      fetcher: getAllWarehouseEntries,
      pageSize: PAGE_SIZE,
    });

  const [selectedDocumentId, setSelectedDocumentId] = useState<string | null>(null);

  useEffect(() => {
    if (selectedDocumentId) {
      getWareHouseTransferById(selectedDocumentId).then((document) => {
        onselect?.(document);
        setOpenAllDocumentsModal(false);
      });
    }
  }, [selectedDocumentId, onselect, setOpenAllDocumentsModal]);
  return (
    <div>
      <DataGrid<IBaseDocument>
        data={data.map((item) => ({
          ...item,
          documentType:
            EStockDocumentTYPE[
              item.documentType as keyof typeof EStockDocumentTYPE
            ],
        }))}
        maxHeight="420px"
        columns={warehouseEntryTableColumns}
        rowKeyField="docId"
        loading={loading}
        fetchMore={fetchMore}
        selectDisabled={false}
        selectedItems={selectedDocumentId || []}
        setSelectedItems={(val) => {
          setSelectedDocumentId(val as string);
        }}
      />
    </div>
  );
};

export default ExistingDocumentModal;
