import * as Yup from "yup";

export const sizeValidationSchema = Yup.object({
  name: Yup.string().required("Size name is required"),
});
