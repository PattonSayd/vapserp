import * as Yup from "yup";

export const sizeGroupValidationSchema = Yup.object({
  name: Yup.string().required("Size group name is required"),
});
