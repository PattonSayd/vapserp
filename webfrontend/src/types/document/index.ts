import { ITableProps } from "ka-table";
import { IPaginationProps } from "../ui/pagination";

export type CreateTab = {
  icon?: string;
  name: string;
  displayName: string;
};
export interface IDocumentTemplateProps<T> {
  columns: ITableProps<T>["columns"];
  document: string;
}

export interface IDocumentResponse<T> {
  content: T[];
  page: IPaginationProps;
}