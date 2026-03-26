import * as Yup from "yup";
export const storeBranchInitialValues = {
  code: "",
  name: "",
  tin: "",
  representativeId: "",
  regionId: "",
  customerId: "",
};
export const storeBranchValidationSchema = Yup.object({
  code: Yup.string().required("Code is required").max(20, "Code must be at most 20 characters"),
  name: Yup.string().required("Name is required").max(150, "Name must be at most 150 characters"),
  tin: Yup.string().max(20, "TIN must be at most 20 characters"),
  representativeId: Yup.string(),
  regionId: Yup.string(),
  customerId: Yup.string(),
});

