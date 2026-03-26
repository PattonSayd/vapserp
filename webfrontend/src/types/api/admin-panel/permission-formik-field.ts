import { PermissionType } from "./roles";

export interface PermissionOption {
  [key: string]: unknown;
  id: string;
  name: string;
}

export interface PermissionFormikFieldProps {
  value: string;
  onChange: (value: string) => void;
  moduleId: string;
  permission: PermissionType;
}
