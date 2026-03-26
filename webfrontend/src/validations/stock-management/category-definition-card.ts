import * as Yup from "yup";

export const categoryValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
});
