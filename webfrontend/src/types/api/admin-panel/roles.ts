export interface RoleFormState { name: string };
export type RecordScope = "NONE" | "OWN" | "ALL";
export interface Tab { id: number; label: string };
export type TimeScope = "ANY" | "CURRENT" | "PAST";
export interface ModulesResponse { modules: ApiModule[] };
export interface PermissionState { [key: string]: boolean };
export interface DropdownOption { id: string; name: string,[key:string]: unknown};
export interface ModulesResponseNodules {modules: ApiModule[]};
export type PermissionType = "view" | "add" | "edit" | "delete";
export interface ModulesPermissionsState { [key: string]: ModuleField };
export type FieldName = "ownRecords" | "recordsOfUsers" | "otherRecords";
export interface RolesButtonConfig { label: string; onClick: () => void; classes: string };
export interface CreateRoleResponse { success: boolean; message?: string; error?: string };
export interface RoleList extends Record<string, unknown> { id: string; name: string; page?: number };
export interface TabNavigationProps { tabs: Tab[]; activeTab: number; onTabChange: (tabId: number) => void };

export interface FormFieldProps {
  fieldConfig: FormFieldConfig;
  onCreateNew: (fieldName: string, value: string) => void;
  onSelect: (fieldName: string, item: DropdownOption) => void;
};

export interface ModuleRowProps {
  module: ModuleField;
  onToggleExpand: (id: string) => void;
  onPermissionChange: ( id: string, permission: PermissionType, value: boolean | string ) => void;
};

export interface FormFieldsColumnProps {
  fields: FormFieldConfig[];
  onCreateNew: (fieldName: string, value: string) => void;
  onSelect: (fieldName: string, item: DropdownOption) => void;
};

export interface FormFieldConfig {
  name: keyof TableFiltersFormData;
  optionsKey: keyof DropdownOptions;
  label: string;
  placeholder: string;
};

export interface ModulePermissions {
  view: boolean | string;
  add: boolean | string;
  edit: boolean | string;
  delete: boolean | string;
};

export interface CreateRoleDetailsProps {
  modules: ModulesPermissionsState;
  visibleModules: ModuleField[];
  onToggleExpand: (id: string) => void;
  onPermissionChange: ( id: string, permission: PermissionType, value: boolean | string ) => void;
};

export interface ModulesPermissionsTabProps {
  modules: { [key: string]: ModuleField };
  visibleModules: ModuleField[];
  onToggleExpand: (id: string) => void;
  onPermissionChange: ( id: string, permission: PermissionType, value: boolean | string ) => void;
};

export interface DropdownOptions {
  warehouses: DropdownOption[];
  bankGroups: DropdownOption[];
  suborganizationGroups: DropdownOption[];
  customerGroups: DropdownOption[];
  cashboxGroups: DropdownOption[];
};

export interface TableFiltersFormData {
  warehouse: string;
  bank: string;
  subOrganization: string;
  customer: string;
  cashbox: string;
  project: string;
};

export interface ModuleField {
  id: string;
  name: string;
  type: string;
  level: number;
  parentId?: string;
  isExpanded: boolean;
  isExpandable: boolean | undefined;
  permissions: ModulePermissions;
  fieldNames?: string[];
};

export interface BackendModule {
  id: string;
  name: string;
  type: string;
  viewRecordScope?: RecordScope;
  viewTimeScope?: TimeScope;
  createRecordScope?: RecordScope;
  createTimeScope?: TimeScope;
  updateRecordScope?: RecordScope;
  updateTimeScope?: TimeScope;
  deleteRecordScope?: RecordScope;
  deleteTimeScope?: TimeScope;
  fieldNames?: string[];
  submenus?: BackendModule[];
};

export type CreateRolePayload = {
  name: string;
  modules: {
    moduleId: string;
    viewRecordScope: "NONE" | "OWN" | "ALL";
    viewTimeScope: "ANY" | "CURRENT" | "PAST";
    createRecordScope: "NONE" | "OWN" | "ALL";
    createTimeScope: "ANY" | "CURRENT" | "PAST";
    updateRecordScope: "NONE" | "OWN" | "ALL";
    updateTimeScope: "ANY" | "CURRENT" | "PAST";
    deleteRecordScope: "NONE" | "OWN" | "ALL";
    deleteTimeScope: "ANY" | "CURRENT" | "PAST";
    fieldPermissions: | { fieldName: string; canEdit: boolean; canView: boolean }[] | null;
  }[];
};

export interface ApiModule {
  id: string;
  name: string;
  type: "MODULE" | "GROUP" | "DEFINITION_CARD";
  viewRecordScope?: RecordScope;
  viewTimeScope?: TimeScope;
  createRecordScope?: RecordScope;
  createTimeScope?: TimeScope;
  updateRecordScope?: RecordScope;
  updateTimeScope?: TimeScope;
  deleteRecordScope?: RecordScope;
  deleteTimeScope?: TimeScope;
  fieldNames?: string[];
  submenus?: ApiModule[];
};

export interface SpecialUseDatesTabFormData {
  ownRecords: string;
  recordsOfUsers: string;
  otherRecords: string;
  startDate: string;
  endDate: string;
  numberOfDays: string;
  ownRecordsOption: string;
  recordsOfUsersOption: string;
  otherRecordsOption: string;
  ownRecordsStartDate: string;
  ownRecordsEndDate: string;
  ownRecordsNumberOfDays: string;
  recordsOfUsersStartDate: string;
  recordsOfUsersEndDate: string;
  recordsOfUsersNumberOfDays: string;
  otherRecordsStartDate: string;
  otherRecordsEndDate: string;
  otherRecordsNumberOfDays: string;
};