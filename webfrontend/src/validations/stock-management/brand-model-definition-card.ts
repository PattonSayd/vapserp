import * as Yup from "yup";

export const brandModelValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
});
