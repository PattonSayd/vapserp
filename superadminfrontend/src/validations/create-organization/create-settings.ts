import * as Yup from "yup";

export const validationSchema = Yup.object({
  defaultCurrency: Yup.string().required("Required"),
  decimalPrecision: Yup.string().required("Required"),
  costingMethod: Yup.string().required("Required"),
  dateFormat: Yup.string().required("Required"),
  industry: Yup.string().required("Required"),
  brandColor: Yup.string()
    .matches(/^#[0-9A-F]{6}$/i, "Invalid color format")
    .required("Required"),
});
