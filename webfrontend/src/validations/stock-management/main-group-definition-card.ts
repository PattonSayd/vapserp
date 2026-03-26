import * as Yup from "yup";

export const mainGroupValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
});
