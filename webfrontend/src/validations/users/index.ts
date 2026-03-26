import * as yup from "yup";

export const createUserValidationSchema = yup.object().shape({
  fullName: yup.string().required("Full name required"),
  email: yup.string().email("Wrong email format").required("Email is required"),
  username: yup.string().required("User name is required"),
  rawPassword: yup
    .string()
    .required("Password is required")
    .matches(RegExp("(.*[a-z].*)"), "Lowercase")
    .matches(RegExp("(.*[A-Z].*)"), "1 Uppercase character")
    .matches(RegExp("(.*\\d.*)"), "1 Number character")
    .matches(RegExp('[!@#$%^&*(),.?":{}|<>]'), "1 Special character")
    .min(8, "minimum 8 characters"),
  isActive: yup.boolean(),
  usageType: yup.string().required("usageType is reguired"),
  defaultWarehouse: yup.string().required("Warehouse is required"),
  roleId: yup.string().required("Role is required"),
  defaultResponsibilityCenter: yup
    .string()
    .required("Responsibility Center is required"),
  defaultCashBox: yup.string().required("Cashbox is required"),
  defaultBank: yup.string().required("Bank is required"),
  defaultCustomer: yup.string().required("Customer is required"),
  defaultProject: yup.string().required("Project is required"),
  defaultEmployee: yup.string().required("Employee is required"),
  userGroup: yup.string().required("User group is required"),
  userPrefix: yup
    .string()
    .required("Prefix is required")
    .max(4, "Max lenght 4")
    .matches(/^[^\d]+$/, "The field must not contain numbers"),
});
