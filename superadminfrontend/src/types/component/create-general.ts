export type GeneralFormValues = {
  companyName: string;
  taxNumber: string;
  sector: string;
  address: string;
  city: string;
  region: string;
  email: string;
  phoneNumber: string;
};

export type CreateGeneralRef = { getValues: () => GeneralFormValues };

export type FieldSingle = {
  type: "single";
  data: {
    label: string;
    name: keyof GeneralFormValues;
    placeholder?: string;
  };
};

export type FieldPair = {
  type: "pair";
  data: {
    label: string;
    name: keyof GeneralFormValues;
    placeholder?: string;
  }[];
};

export type FormFieldConfig = FieldSingle | FieldPair;
