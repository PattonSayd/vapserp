import { createCols } from "@/utils/create-table-col";
import { ITableProps } from "ka-table";

export const organizationTableColumns: ITableProps["columns"] = createCols([
  ["name", "Name"],
  ["contactEmail", "Contact Email"],
  ["contactPhone", "Contact Phone"],
  ["sector", "Sector"],
  ["taxNumber", "Tax Number"],
  ["createdAt", "Created At"],
  ["active", "Active"],
]);
