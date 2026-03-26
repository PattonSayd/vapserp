import * as Yup from "yup";
export const responsibilityCenterValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
});
