import * as Yup from "yup";

export const colorGroupValidationSchema = Yup.object({
  name: Yup.string().required("Color name is required"),
});

export const colorGroupInitialValues = {
  name: "",
};
