import * as Yup from "yup";

export const validationSchema = Yup.object({
  companyName: Yup.string().required("Required"),
  taxNumber: Yup.string().required("Required"),
  sector: Yup.string().required("Required"),
  address: Yup.string().required("Required"),
  city: Yup.string().required("Required"),
  region: Yup.string().required("Required"),
  email: Yup.string().email("Invalid email").required("Required"),
  phoneNumber: Yup.string().required("Required"),
});
