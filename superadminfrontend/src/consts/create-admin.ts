import { AdminFormValues } from "@/types/component/create-admin-type";

export const initialValues: AdminFormValues = {
  adminFullName: "",
  adminPassword: "",
  adminPhoneNumber: "",
};

export const formFieldsConfig = [
  {
    name: "adminFullName",
    label: "Admin Full Name *",
  },
  {
    name: "adminPassword",
    label: "Admin Password *",
    type: "password",
  },
  {
    name: "adminPhoneNumber",
    label: "Admin Phone Number *",
  },
];
