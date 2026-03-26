import * as Yup from "yup";

const hexColorRegex = /^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$/;

export const colorValidationSchema = Yup.object({
  name: Yup.string().required("Color name is required"),
  hexCode: Yup.string()
    .required("Hex code is required")
    .matches(hexColorRegex, "Hex code must be valid (e.g., #ff0000 or #f00)"),
});
