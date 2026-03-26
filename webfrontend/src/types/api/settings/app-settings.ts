import { CostingMethodEnum } from "@/enums/settings";

export interface IAppSettings {
  id?: string;
  defaultCurrency?: {
    id?: string;
    name?: string;
    code?: string;
    symbol?: string;
  } | null;
  decimalPlaces?: number | null;
  tax?: number | null;
  industry?: string | null;
  costingMethod?: CostingMethodEnum | null;
  dateFormat?: string | null;
  country?: string | null;
  city?: string | null;
  region?: string | null;
  address?: string | null;
  brandColor?: string | null;
}

export interface IOrganizationParametersFormValues {
  industry: string;
  country: string | null;
  city: string | null;
  region: string | null;
  address: string | null;
  defaultCurrencyId: string;
  tax: string;
  costingMethod: string;
  dateFormat: string;
  decimalPlaces: string;
  brandColor: string | null;
}

export interface IIndustry {
  name: string;
  displayName: string;
}

