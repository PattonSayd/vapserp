import * as Yup from "yup";

export const transferEntryWarehouseDocumentValidationSchema = Yup.object({
  warehouseId: Yup.string(),
  documentNumber: Yup.string(),
  externalDocumentDate: Yup.string(),
  externalDocumentNumber: Yup.string(),
  documentDate: Yup.string().required("Document date is required"),
  documentSerial: Yup.string().matches( /^[A-Za-z0-9]{1,4}$/, "Document serial must be exactly 4 alphanumeric characters" ),
});
