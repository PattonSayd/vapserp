import * as Yup from "yup";
export const serviceInitialValues = {
  code: "",
  name: "",
  foreignName: "",
  taxCode: "",
  mainGroupId: "",
  subGroupId: "",
  unitId: "",
  taxId: "",
  accountId: "",
};
export const serviceValidationSchema = Yup.object({
  code: Yup.string().required("Code is required").max(20, "Code must be at most 20 characters"),
  name: Yup.string().required("Name is required").max(150, "Name must be at most 150 characters"),
  foreignName: Yup.string(),
  taxCode: Yup.string(),
  mainGroupId: Yup.string(),
  subGroupId: Yup.string(),
  unitId: Yup.string().required("Unit is required"),
  taxId: Yup.string().required("Tax is required"),
  accountId: Yup.string(),
});