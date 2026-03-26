import { useMemo } from "react";
import { PAGE_SIZE } from "@/services/admin-panel/user-card";
import { getAllRoles } from "@/services/admin-panel/role-card";
import { getAllProject } from "@/services/admin-panel/project-card";
import { getAllCustomer } from "@/services/admin-panel/customer-card";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { getAllUserGroup } from "@/services/admin-panel/user-group-card";
import { getAllBankAccount } from "@/services/admin-panel/bank-account-card";
import { getAllCashAccount } from "@/services/admin-panel/cash-account-card";
import { AutocompleteItem, FormDataCreateRole } from "@/types/api/admin-panel/users";
import { getAllWarehouses } from "@/services/stock-management/warehouse-definition-card";
import { getAllResponsibilityCenter } from "@/services/stock-management/responsibility-center-definition-card";

export const INPUT_CONFIGS = [
  { label: "User Prefix", field: "userPrefix", type: "text" },
  { label: "Full Name", field: "fullName", type: "text" },
  { label: "User Name", field: "username", type: "text" },
  { label: "Password", field: "rawPassword", type: "text" },
  { label: "Email", field: "email", type: "email" },
  // { label: "Active", field: "isActive", type: "checkbox" },
  { label: "Default Warehouse", field: "defaultWarehouse", type: "autocomplete", dataKey: "warehouse", labelKey: "name" },
  { label: "Select Role", field: "roleId", type: "autocomplete", dataKey: "roles", labelKey: "name" },
  { label: "Default Responsibility Center", field: "defaultResponsibilityCenter", type: "autocomplete", dataKey: "responsibilityCenter", labelKey: "name" },
  { label: "Default CashBox", field: "defaultCashBox", type: "autocomplete", dataKey: "cashAccount", labelKey: "name" },
  { label: "Default Bank", field: "defaultBank", type: "autocomplete", dataKey: "bankAccount", labelKey: "name" },
  { label: "Default Customer", field: "defaultCustomer", type: "autocomplete", dataKey: "customer", labelKey: "name" },
  { label: "Default Project", field: "defaultProject", type: "autocomplete", dataKey: "project", labelKey: "name" },
  { label: "User Group", field: "userGroup", type: "autocomplete", dataKey: "userGroup", labelKey: "name" },
  { label: "Default Employee", field: "defaultEmployee", type: "text" },
  { label: "Usage Type", field: "usageType", type: "select" },
] as const;

export const EMPTY_FORM_DATA: FormDataCreateRole = {
  fullName: "", email: "", username: "", rawPassword: "", isActive: true, usageType: null, defaultWarehouse: "",
  roleId: "", defaultResponsibilityCenter: "", defaultCashBox: "", defaultBank: "", defaultCustomer: "", 
  defaultProject: "", defaultEmployee: "199c9161-4260-4000-8eeb-d6b4d9f64880", userGroup: "", userPrefix: ""
};

// config down data
export const DATA_CONFIGS = [
  { key: "roles", fetcher: getAllRoles },
  { key: "warehouse", fetcher: getAllWarehouses },
  { key: "responsibilityCenter", fetcher: getAllResponsibilityCenter },
  { key: "cashAccount", fetcher: getAllCashAccount },
  { key: "bankAccount", fetcher: getAllBankAccount },
  { key: "project", fetcher: getAllProject },
  { key: "userGroup", fetcher: getAllUserGroup },
  { key: "customer", fetcher: getAllCustomer },
];

export const useAllAutocompleteData = () => {
  const rolesData = useInfiniteFetch({ fetcher: getAllRoles, pageSize: PAGE_SIZE });
  const warehouseData = useInfiniteFetch({ fetcher: getAllWarehouses, pageSize: PAGE_SIZE });
  const responsibilityCenterData = useInfiniteFetch({ fetcher: getAllResponsibilityCenter, pageSize: PAGE_SIZE });
  const cashAccountData = useInfiniteFetch({ fetcher: getAllCashAccount, pageSize: PAGE_SIZE });
  const bankAccountData = useInfiniteFetch({ fetcher: getAllBankAccount, pageSize: PAGE_SIZE });
  const projectData = useInfiniteFetch({ fetcher: getAllProject, pageSize: PAGE_SIZE });
  const userGroupData = useInfiniteFetch({ fetcher: getAllUserGroup, pageSize: PAGE_SIZE });
  const customerData = useInfiniteFetch({ fetcher: getAllCustomer, pageSize: PAGE_SIZE });

  // All datta push in 1 obj
  const dataMap = useMemo(() => {
    const allData = [
      rolesData, warehouseData, responsibilityCenterData, cashAccountData, bankAccountData, projectData, 
      userGroupData, customerData
    ];

    const map: Record<string, AutocompleteItem[]> = {};
    
    // DATA_CONFIGS for add key
    DATA_CONFIGS.forEach(({ key }, index) => {
      const { data } = allData[index];
      map[key] = (data as AutocompleteItem[]) || [];
    });
    
    return map;
  }, [ rolesData, warehouseData, responsibilityCenterData, cashAccountData, bankAccountData, projectData, 
    userGroupData, customerData
  ]); // all hook dep
  return dataMap;
};