export type GeneralFormValues = {
  companyName: string;
  taxNumber: string;
  address: string;
  sector: string;
  email: string;
  phoneNumber: string;
  city: string;
  region: string;
};

export type AdminFormValues = {
  adminFullName: string;
  adminPassword: string;
  adminPhoneNumber: string;
};

export type SettingsFormValues = {
  defaultCurrency: string;
  decimalPrecision: string;
  industry: string;
  costingMethod: string;
  dateFormat: string;
  brandColor: string;
};

export type GeneralFormHandle = {
  getValues: () => GeneralFormValues;
};

export type AdminFormHandle = {
  getValues: () => AdminFormValues;
};

export type SettingsFormHandle = {
  getValues: () => SettingsFormValues;
};
