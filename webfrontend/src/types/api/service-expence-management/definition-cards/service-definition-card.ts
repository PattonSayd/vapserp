export type RowId = string | number;
export interface IServiceDefinitionCardCreateProps {
  open: boolean;
  refetchService: () => void;
  setOpenModal: (open: boolean) => void;
}
export interface IService {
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
export type FlattenedService = {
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
export interface IServiceCreateValues {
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