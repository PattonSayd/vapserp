import * as Yup from "yup";

export const shelfInitialValues = {
  name: "",
  description: "",
};

export const shelfValidationSchema = Yup.object({
  name: Yup.string().required("Name is required"),
  description: Yup.string().required("Description is required"),
});
