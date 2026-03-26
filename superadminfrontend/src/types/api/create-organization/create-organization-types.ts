export interface IOrganization {
  id: string;
  name: string;
  schemaName: string;
  address: string;
  sector: string;
  taxNumber: string;
  contactEmail: string;
  contactPhone: string;
  active: boolean;
  createdAt: string;
}

export interface CreateOrganizationPayload {
  companyName: string;
  taxNumber: string;
  address: string;
  sector: string;
  email: string;
  phoneNumber: string;
  adminFullName: string;
  adminPassword: string;
  adminPhoneNumber: string;
  parameters: {
    defaultCurrencyId: string;
    decimalPlaces: string | number;
    tax: string | number;
    industry: string;
    costingMethod: string;
    dateFormat: string;
    country: string;
    city: string;
    region: string;
    address: string;
    brandColor: string;
  };
}

export interface IPaginationPageProps {
  totalElements: number;
  totalPages: number;
  currentPage: number;
  pageSize: number;
}

export interface IGetAllOrganizationsResponse {
  content: IOrganization[];
  page: IPaginationPageProps;
}
