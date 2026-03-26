import * as Yup from "yup";

export const createTransferEntryWarehouseDocumentInmitialValues = {
  stock: "",
  unit: "",
  quantity: 1,
  unitPrice: 0,
  amount: 0,
  comment: "",
  netAmount: 0,
  warehouseId: "",
  projectId: "",
  code: "",
  responsibilityCenterId: "",
  currency:""
};

export const createTransferEntryWarehouseDocumentInmitialValidationSchema =
  Yup.object({
    stock: Yup.string().required("Məhsul seçilməlidir."),
    unit: Yup.string(),
    quantity: Yup.number()
      .min(1, "Miqdar ən azı 1 olmalıdır.")
      .required("Miqdar daxil edilməlidir."),
    unitPrice: Yup.number()
      .min(0, "Vahid qiymət mənfi ola bilməz.")
      .required("Vahid qiymət daxil edilməlidir."),
    amount: Yup.number()
      .min(0, "Məbləğ mənfi ola bilməz.")
      .required("Məbləğ daxil edilməlidir."),
    comment: Yup.string(),
    netAmount: Yup.number()
      .min(0, "Xalis məbləğ mənfi ola bilməz.")
      .required("Xalis məbləğ daxil edilməlidir."),
    warehouseId: Yup.string(),
    projectId: Yup.string(),
    responsibilityCenterId: Yup.string(),
    code: Yup.string(),
    currency: Yup.string(),
  });