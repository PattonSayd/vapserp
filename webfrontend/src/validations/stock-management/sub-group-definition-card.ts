import * as Yup from "yup";

export const subGroupValidationSchema = Yup.object().shape({
  mainGroupId: Yup.string().required("Main Group seçilməlidir"),
  name: Yup.string().required("Sub Group adı boş ola bilməz"),
});
