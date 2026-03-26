import * as Yup from "yup";
import { ECalculationType, EIncludeTax, EOperator } from "@/enums/price-type-list";

export const priceListTypeInitialValues = {
  name: "",
  value: 1,
  priceType: "",
  expirationDate: "",
  includeTax: EIncludeTax.YES,
  operatorEnum: EOperator.ADDITION,
  calculationType: ECalculationType.MANUAL, 
};

export const priceListTypeValidationSchema = Yup.object({
  expirationDate: Yup.string(),
  value: Yup.number().nullable(),
  operatorEnum: Yup.mixed().nullable(),
  name: Yup.string().required("Name is required"),
  includeTax: Yup.string().required("Include Tax is required"),
  calculationType: Yup.string().required("Calculation Type is required"),

  priceType: Yup.string().when("calculationType", {
    is: (val: number) => val == ECalculationType.FORMULA,
    then: (schema) => schema.required("Price Type is required"),
    otherwise: (schema) => schema.notRequired(),
  }),

});

