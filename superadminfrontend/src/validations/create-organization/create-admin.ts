import * as Yup from "yup";

export const validationSchema = Yup.object({
  adminFullName: Yup.string().required("Required"),
  adminPhoneNumber: Yup.string().required("Required"),
  adminPassword: Yup.string().min(8, "Password must be at least 8 characters").required("Required"),
});
