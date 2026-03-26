import { FormFieldConfig, GeneralFormValues } from "@/types/component/create-general";

export const initialValues: GeneralFormValues = {
  companyName: "",
  taxNumber: "",
  sector: "",
  address: "",
  city: "",
  region: "",
  email: "",
  phoneNumber: "",
};

export const formFieldsConfig: FormFieldConfig[] = [
  {
    type: "single",
    data: {
      label: "Company Name *",
      name: "companyName",
      placeholder: "Cahan Motors",
    },
  },
  {
    type: "pair",
    data: [
      { label: "Tax Number *", name: "taxNumber", placeholder: "18" },
      { label: "Sector *", name: "sector", placeholder: "Automotive" },
    ],
  },
  {
    type: "single",
    data: { label: "Address *", name: "address", placeholder: "BABEK PR." },
  },
  {
    type: "pair",
    data: [
      { label: "City *", name: "city", placeholder: "BAKU" },
      { label: "Region *", name: "region", placeholder: "ABSHERON" },
    ],
  },
  {
    type: "pair",
    data: [
      { label: "Email *", name: "email", placeholder: "info@cahan.az" },
      {
        label: "Phone Number *",
        name: "phoneNumber",
        placeholder: "+994 50 555 55 55",
      },
    ],
  },
];
