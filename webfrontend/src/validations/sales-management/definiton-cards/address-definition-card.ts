import * as Yup from "yup";
export const addressValidationSchema = Yup.object().shape({
  customerId: Yup.string().required("Customer is required"),
  storeBranchId: Yup.string().nullable(),
  address: Yup.string()
    .required("Address is required")
    .max(50, "Address must be at most 50 characters"),
  countryId: Yup.string().required("Country is required"),
  cityId: Yup.string().required("City is required"),
  districtId: Yup.string().nullable(), 
  street: Yup.string()
    .max(100, "Street must be at most 100 characters")
    .nullable(),
  buildingNumber: Yup.string()
    .max(20, "Building number must be at most 20 characters")
    .nullable(),
  postalCode: Yup.string()
    .max(10, "Postal code must be at most 10 characters")
    .nullable(),
  latitude: Yup.string()
    .max(50, "Latitude must be at most 50 characters")
    .nullable(),
  longitude: Yup.string()
    .max(50, "Longitude must be at most 50 characters")
    .nullable(),
});
export const addressInitialValues = {
  customerId: "",
  storeBranchId: "",
  address: "",
  countryId: "",
  cityId: "",
  districtId: "",
  street: "",
  buildingNumber: "",
  postalCode: "",
  latitude: "",
  longitude: "",
};

