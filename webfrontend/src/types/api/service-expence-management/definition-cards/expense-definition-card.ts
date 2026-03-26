export type RowId = string | number;
export interface IExpenseDefinitionCardCreateProps {
  open: boolean;
  refetchExpense: () => void;
  setOpenModal: (open: boolean) => void;
}
export interface IExpense {
  id: string;
  name?: string;
  foreignName?: string;
  taxCode?: string;
  mainGroup?: ICommon;
  subGroup?: ICommon;
  unit?: ICommon;
  tax?: ICommon;
  accounting?: ICommon;
}
export type FlattenedExpense = {
  id: string;
  name: string;
  foreignName: string;
  taxCode: string;
  unit: string;
  mainGroup: string;
  subGroup: string;
  tax: string;
  accounting: string;
};
export interface IExpenseCreateValues {
  code: string;
  name: string;
  foreignName: string;
  taxCode: string;
  mainGroupId: string;
  subGroupId: string;
  unitId: string;
  taxId: string;
  accountId: string;
}
interface ICommon {
  id: string;
  name: string;
}