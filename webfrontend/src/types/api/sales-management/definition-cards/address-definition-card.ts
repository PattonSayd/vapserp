export interface IAddressDefinitionCardCreateProps {
  open: boolean;
  refetchAddress: () => void;
  setOpenModal: (open: boolean) => void;
}

export interface IAddressCreateValues {
  customerId: string;
  storeBranchId?: string;
  address: string;
  countryId: string;
  cityId: string;
  districtId?: string;
  street?: string;
  buildingNumber?: string;
  postalCode?: string;
  latitude?: string;
  longitude?: string;
}
export interface IAddress extends Record<string, unknown> {
  id: string;
  addressNo?: number;
  customerId: string;
  customerName?: string;
  storeBranchId?: string;
  storeBranchName?: string;
  address: string;
  countryId: string;
  countryName?: string;
  cityId: string;
  cityName?: string;
  districtId?: string;
  districtName?: string;
  street?: string;
  buildingNumber?: string;
  postalCode?: string;
  latitude?: string;
  longitude?: string;
}
export interface IStoreBranchApiResponse {
  id: string;
  name: string;
  code: string;
  tin: string;
  representative?: {
    fullName: string;
  };
  region?: {
    name: string;
  };
  customer?: {
    name: string;
  };
}
export interface IAddressApiResponse {
  id: string;
  addressNo?: number;
  address: string;
  street?: string;
  buildingNumber?: string;
  postalCode?: string;
  latitude?: string;
  longitude?: string;
  customer?: {
    id: string;
    name: string;
  };
  storeBranch?: {
    id: string;
    name: string;
  };
  country?: {
    id: string;
    name: string;
  };
  city?: {
    id: string;
    name: string;
  };
  district?: {
    id: string;
    name: string;
  };
}

