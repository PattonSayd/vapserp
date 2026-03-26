import React from "react";
import DataGrid from "../data-grid";
import { IProps } from "@/types/component/stock-table";
import { organizationTableColumns } from "@/consts/table-columns";
import { getAllOrganizations } from "@/services/create-organization/create-organization";
import { IOrganization,IGetAllOrganizationsResponse } from "@/types/api/create-organization/create-organization-types";

const StockTable = ({
  onAddClick,
  isGroupingEnabled = false,
  selectDisabled = true,
  disabledActions,
  selectedItems,
  setSelectedItems,
}: IProps) => {
  const [organizations, setOrganizations] = React.useState<IOrganization[]>([]);
  const [pageNumber, setPageNumber] = React.useState(0);
  const [totalElements, setTotalElements] = React.useState(0);

  const fetchOrganizations = async (page: number) => {
    const { content, page: pageInfo }: IGetAllOrganizationsResponse =
      await getAllOrganizations(page);

    setOrganizations(content);
    setTotalElements(pageInfo.totalElements);
  };

  React.useEffect(() => {
    fetchOrganizations(pageNumber);
  }, [pageNumber]);

  return (
    <DataGrid
      data={organizations}
      rowKeyField="id"
      page={pageNumber}
      onAddClick={onAddClick}
      setPage={setPageNumber}
      columns={organizationTableColumns}
      selectDisabled={selectDisabled}
      selectedItems={selectedItems}
      totalElements={totalElements}
      setSelectedItems={setSelectedItems}
      disabledActions={disabledActions}
      isGroupingEnabled={isGroupingEnabled}
      isColumnSearchEnabled={true}
    />
  );
};

export default StockTable;
