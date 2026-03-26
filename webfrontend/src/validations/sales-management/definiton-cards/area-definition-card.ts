import * as Yup from "yup";
export const areaInitialValues = {
  code: "",
  name: "",
  areaType: "",
  description: "",
  parentId: "",
};
export const areaValidationSchema = Yup.object({
  code: Yup.string().required("Code is required"),
  name: Yup.string().required("Name is required"),
  areaType: Yup.string().required("Area Type is required"),
  description: Yup.string(),
  parentId: Yup.string().when("areaType", {
    is: (val: string) => val && val !== "COUNTRY",
    then: (schema) => schema.required("Parent area is required"),
    otherwise: (schema) => schema,
  }),
});