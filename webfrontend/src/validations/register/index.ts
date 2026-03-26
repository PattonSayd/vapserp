import * as Yup from "yup";

export const createOrganizationInitialValues = {
  companyName: "Nizam and Partners",
  taxNumber: "18%",
  address: "Bakı ş. Nəriman Nərimanov r-nu",
  sector: "İT-Sector",
  email: "nizam.sixmetov.17@gmail.com",
  phoneNumber: "0507530862",
  adminFullName: "Nizam Sixmetov",
  adminPassword: "nizam123",
  adminPhoneNumber: "0507530862",
};

export const createOrganizationValidationSchema = Yup.object().shape({
  companyName: Yup.string().required("Company name is required"),
  taxNumber: Yup.string().required("Tax number is required"),
  address: Yup.string().required("Address is required"),
  sector: Yup.string().required("Sector is required"),
  email: Yup.string().email("Invalid email").required("Email is required"),
  phoneNumber: Yup.string().required("Phone number is required"),
  adminFullName: Yup.string().required("Full Name is required"),
  adminPassword: Yup.string().required("Password is required").min(6, "Min 6 character"),
  adminPhoneNumber: Yup.string().required("Phone number is required"),
});
