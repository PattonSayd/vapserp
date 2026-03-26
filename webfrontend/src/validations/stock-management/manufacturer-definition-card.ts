import * as Yup from "yup";

export const manufacturerValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
});
