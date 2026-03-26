import * as Yup from "yup";

export const unitInitialValues = {
  code: "",
  unitType: "",
};

export const unitValidationSchema = Yup.object({
  code: Yup.string().required("Unit Name is required"),
  unitType: Yup.string().required("Unit Type is required"),
});
