"use client";
import React from "react";
import { RowId } from "@/types/common/data-grid";
import { useModuleTabs } from "@/store/module-tabs";
import DataGrid from "@/components/common/data-grid";
import { getAllDocuments } from "@/services/documents";
import { IDocumentResponse, IDocumentTemplateProps } from "@/types/document";



const Document = <T extends Record<string, unknown> & { id: RowId; },>({columns,document }: IDocumentTemplateProps<T>) => {
  const { addTab, setActiveTab,activeTab } = useModuleTabs((state) => state);

  const [data, setData] = React.useState<T[]>([]);
  const [pageNumber, setPageNumber] = React.useState<number>(0);
  const [totalElements, setTotalElements] = React.useState<number>(0);


  const fetchDocument = async (page: number) => {
    const response: IDocumentResponse<T> = await getAllDocuments(document, page);
    setData(response.content);
    setTotalElements(response.page.totalElements);
  }

  React.useEffect(() => {
    fetchDocument(pageNumber);

    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [pageNumber]);

  const handleAdd = () => {
    const createTab = {
        id:activeTab?.displayName,
        icon: "DOCUMENTS",
        displayName: activeTab?.displayName + "( Create/Edit )",
        name: activeTab?.name + '_CREATE',
      };
    addTab(createTab);
    setActiveTab(createTab);
  };

  return (
    <DataGrid
      data={data}
      columns={columns}
      page={pageNumber}
      rowKeyField={"docId"}
      setPage={setPageNumber}
      totalElements={totalElements}
      onAddClick={handleAdd}
    />
  );
};

export default Document;