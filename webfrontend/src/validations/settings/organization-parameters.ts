import * as Yup from "yup";
import { DecimalPrecisionEnum,CostingMethodEnum } from "@/enums/settings";
import { IOrganizationParametersFormValues } from "@/types/api/settings/app-settings";

export const organizationParametersInitialValues: IOrganizationParametersFormValues ={
    industry: "",
    country: null,
    city: null,
    region: null,
    address: null,
    defaultCurrencyId: "",
    tax: "",
    costingMethod: CostingMethodEnum[CostingMethodEnum.FIFO],
    dateFormat: "",
    decimalPlaces: DecimalPrecisionEnum[DecimalPrecisionEnum.TWO],
    brandColor: null,
  };

export const organizationParametersValidationSchema = Yup.object({
  industry: Yup.string().required("Industry is required"),
  country: Yup.string().required("Country is required"),
  city: Yup.string().nullable(),
  region: Yup.string().nullable(),
  address: Yup.string().nullable(),
  defaultCurrencyId: Yup.string().required("Main currency is required"),
  tax: Yup.string().required("Tax is required"),
  costingMethod: Yup.string().required("Costing method is required"),
  dateFormat: Yup.string().required("Date format is required"),
  decimalPlaces: Yup.string().required("Decimal precision is required"),
  brandColor: Yup.string().nullable(),
});


