// import { ITableProps } from "ka-table";
// import { DisabledActions } from "@/types/common/data-grid";
export type RowId = string | number;
export interface ICustomer {
  id: string;
  name?: string;
  code?: string;
  tin?: string;
  omvTaxType?:ICommon;
  partyType?: string;
  businessType?: string;
  currency?: ICommon;
  chainOfStores?: boolean;
  representative?: ICommon;
  mainGroup?: ICommon;
  subGroup?: ICommon;
  region?: ICommon;
  priceType?: ICommon;
}
export type FlattenedCustomer = Omit<
  ICustomer,
  "currency" | "representative" | "mainGroup"  | "subGroup" | "region"  | "priceType" | "omvTaxType" 
> & {
  currency: string;
  representative: string;
  mainGroup: string;
  subGroup:string;
  region: string;
  priceType:string;
  omvTaxType:string;
};
export interface ICustomerCreateValues {
    code: string;
    name: string;
    tin: string;
    omvTaxTypeId: string | null;
    partyType: number | string;
    businessType: number | string;
    currencyId: string;
    chainOfStores: boolean;
    representativeId: string;
    mainGroupId: string;
    subGroupId: string;
    regionId: string;
    priceTypeId: string;
    branches: ISelectedBranches[] | IBranchForAPI[];
    addresses: ISelectedAddresses[];
    additionalDetails: ISelectedAdditionalDetails[] | IAdditionalDetailsForAPI[];

}
export interface IBranchForAPI {
    code: string;
    fullName: string;
    tin: string;
    representativeId: string;
    regionId: string;
}

export interface IAdditionalDetailsForAPI {
    detailKey: string;
    detailValue: string;
}
export interface ISelectedBranches {
    id: string;
    code: string;
    fullName: string;
    tin: string;
    representative: ICommon;
    region: ICommon;
    customer?: ICommon;
    auditable?: IAuditable;
    [key: string]: unknown;

}
export interface ISelectedAddresses {
    id: string;
    addressNo: number;
    address: string;
    country:ICommon
    city:ICommon
    district:ICommon
    street: string;
    buildingNumber: string;
    latitude: string;
    longitude: string;
    postalCode: string;
    customer:ICommon
    storeBranchId: string | null;
    auditable:IAuditable
    [key: string]: unknown;
}
export interface ISelectedAdditionalDetails {
    detailKey: string;
    detailValue: string;
    storeBranchId: string | null;
}
export interface IAdditionalDetails {
    id: string;
    detailKey?: string;
    detailValue?: string;
    storeBranchId?: string | null;
    [key: string]: unknown;
}
export interface IAddress {
    id: string;
    address: string;
    country: ICommon;
    district: ICommon;
    city: ICommon;
    street: string;
    buildingNumber: string;
    latitude: string;
    longitude: string;
    postalCode: string;
    storeBranchId: string | null;
    addressNo: number;
    customer: ICommon;
    auditable: IAuditable;
    storeBranch?: ICommon;
}
interface IAuditable {
        deleted: boolean,
        createdById: string,
        createdByName: string
}
interface ICommon {
        id: string;
        name: string;
    };
export interface AdditonalDetailsProps {
  selectedData: IAdditionalDetails[];
  setSelectedData: (details: IAdditionalDetails[]) => void;
  setFieldValue: (field: string, value: unknown, shouldValidate?: boolean) => void;
}
export interface IAdressesProps {
  selectedData: IAddress[];
  setSelectedData: (addresses: IAddress[]) => void;
  setFieldValue: (field: string, value: unknown, shouldValidate?: boolean) => void;
}
export interface BranchErrorWatcherProps {
  setErrorMessage: (message: string) => void;
  setOpenErrorModal: (open: boolean) => void;
}
export interface IBranchesProps {
  selectedData: ISelectedBranches[];
  setSelectedData: (branches: ISelectedBranches[]) => void;
  setFieldValue: (field: string, value: unknown, shouldValidate?: boolean) => void;
  defaultTin?: string;
  defaultRepresentativeId?: string;
  defaultRegionId?: string;
}

export interface ChainOfStoresWatcherProps {
  activeTab: number;
  setActiveTab: (tab: number) => void;
}
export interface IProps {
    setSubGroupFilters: (filters: { column: string; value: string; operator: string }[]) => void;
}