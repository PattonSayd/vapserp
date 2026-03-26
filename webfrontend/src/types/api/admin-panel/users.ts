import { FormikProps } from "formik";

export interface UserRole { id: string; name: string };
export interface AutocompleteItem { id: string;  [key: string]: unknown };
export interface GetAllUser extends Record<string, unknown> { id: string; name: string; page?: number; role: UserRole };

export type FormDataCreateRole = {
  [K in Exclude<FormField, "isActive" | "usageType">]: string 
} & { isActive: boolean; usageType: number | null };

export type InputConfig = {
  label: string;
  field: FormField;
  type?: "text" | "email" | "tel" | "checkbox";
  placeholder?: string;
};

export type InputConfigFormField = {
  label: string;
  field: keyof FormDataCreateRole;
  type: "text" | "email" | "checkbox" | "autocomplete" | "defaultCustomer" | string;
  dataKey?: string;
  labelKey?: string;
};

export interface FormFieldProps {
  config: InputConfigFormField;
  formikProps: FormikProps<FormDataCreateRole>;
  dataMap: Record<string, AutocompleteItem[]>;
};
export interface CreateUserPayload {
  username: string;
  fullName: string;
  rawPassword: string;
  email: string;
  defaultWarehouse: string;
  defaultResponsibilityCenter: string;
  defaultCashBox: string;
  defaultBank: string;
  defaultCustomer: string;
  defaultProject: string;
  defaultEmployee: string;
  userGroup: string;
  roleId: string;
  isActive: boolean;
  usageType: number | null;
}

export type FormField =
  | "fullName"
  | "email"
  | "username"
  | "rawPassword"
  | "isActive"
  | "usageType"
  | "defaultWarehouse"
  | "roleId"
  | "defaultResponsibilityCenter"
  | "defaultCashBox"
  | "defaultBank"
  | "defaultCustomer"
  | "defaultProject"
  | "defaultEmployee"
  | "userGroup"
  | "userPrefix";
