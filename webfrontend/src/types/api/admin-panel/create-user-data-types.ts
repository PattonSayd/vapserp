import { RoleList } from "./roles";
import { AllProject } from "./project";
import { AllCustomer } from "./customer";
import { AllUserGroup } from "./user-group";
import { AllCashAccount } from "./cash-accounts";
import { GetAllBankAccount } from "./bank-account";

export type DataConfigKey = keyof DataMapElementTypes;
export type PreciseDataMap = { [K in DataConfigKey]: DataMapElementTypes[K][] };
export interface DataMapElementTypes {
  roles: RoleList;
  cashAccount: AllCashAccount;
  bankAccount: GetAllBankAccount;
  project: AllProject;
  userGroup: AllUserGroup;
  customer: AllCustomer;
}
