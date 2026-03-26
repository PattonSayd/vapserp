import * as Yup from "yup";
import { EBarcodeType } from "@/enums/barcode-types";

export const unitInitialValues = {
  code: "",
  unitType: "",
};

export const barcodeInitialValues = {
  sizeId: "",
  colorId: "",
  unitId: "",
  barcode: "",
  stockId: "",
  barcodeType: EBarcodeType[EBarcodeType.EAN13],
};

export const unitValidationSchema = Yup.object({
  code: Yup.string().required("Unit Name is required"),
  unitType: Yup.string().required("Unit Type is required"),
});

export const barcodeValidationSchema = Yup.object({
  sizeId: Yup.string(),
  colorId: Yup.string(),
  unitId: Yup.string().required("Unit is required"),
  stockId: Yup.string().required("Product is required"),
  barcode: Yup.string().required("Barcode is required"),
  barcodeType: Yup.string().required("Type is required"),
});
