import * as Yup from "yup";
import { EProductType } from "@/enums/stock";
import { IProductCreateValues } from "@/types/api/stock-management/product-definition-card";

export const productDefinitionInitialValues: IProductCreateValues = {
  code: "",
  name: "",
  shortName: "",
  foreignName: "",
  type: EProductType[EProductType.INVOICE_PRODUCT],
  mainGroupId: "",
  subGroupId: "",
  manufacturerId: "",
  categoryId: "",
  brandId: "",
  shelfId: "",
  supplierId: "",
  canBelowZero: true,
  weightProduct: false,
  oddOnly: false,
  useExpiredDate: false,
  minLevel: 0,
  maxLevel: 0,
  availableForOrder: true,
  availableForSale: true,
  availableForPurchase: true,
  availableForReturn: true,
  isDisabled: false,
  serialNumberTracking: false,
  trackingPartialNumber: false,
  trackingByColor: false,
  trackingBySize: false,
  colorGroupId: "",
  sizeGroupId: "",
  eTaxId: "",
  taxId: "",
  margin: 0,
  stockUnits: [],
  barcodes: [],
  prices: [],
};
export const productDefinitionValidationSchema = Yup.object({
  code: Yup.string().required("Code is required"),
  name: Yup.string().required("Full Name is required"),
  type: Yup.string().required("Product Type is required"),
  shortName: Yup.string(),
  foreignName: Yup.string(),
  mainGroupId: Yup.string(),
  subGroupId: Yup.string(),
  manufacturerId: Yup.string(),
  categoryId: Yup.string(),
  brandId: Yup.string(),
  shelfId: Yup.string(),
  supplierId: Yup.string(),
  canBelowZero: Yup.boolean(),
  weightProduct: Yup.boolean(),
  oddOnly: Yup.boolean(),
  useExpiredDate: Yup.boolean(),
  minLevel: Yup.number(),
  maxLevel: Yup.number(),
  availableForOrder: Yup.boolean(),
  availableForSale: Yup.boolean(),
  availableForPurchase: Yup.boolean(),
  availableForReturn: Yup.boolean(),
  isDisabled: Yup.boolean(),
  serialNumberTracking: Yup.boolean(),
  trackingPartialNumber: Yup.boolean(),
  trackingByColor: Yup.boolean(),
  trackingBySize: Yup.boolean(),
  colorGroupId: Yup.string(),
  sizeGroupId: Yup.string(),
  eTaxId: Yup.string(),
  taxId: Yup.string(),
  margin: Yup.number()
    .required("Margin is required")
    .min(0, "Margin must be at least 0"),
  stockUnits: Yup.array().of(
    Yup.object({
      mainUnit: Yup.boolean(),
      unitId: Yup.string(),
      capacity: Yup.number().min(0, "Capacity must be at least 0"),
      grossWeight: Yup.number().min(0, "Gross Weight must be at least 0"),
      netWeight: Yup.number().min(0, "Net Weight must be at least 0"),
      coefficient: Yup.number().min(0, "Coefficient must be at least 0"),
    })
  ),
  barcodes: Yup.array().of(
    Yup.object({
      barcode: Yup.string().nullable(),
      barcodeType: Yup.number().required(),
      unitId: Yup.string().nullable(),
      colorId: Yup.string().nullable(),
      sizeId: Yup.string().nullable(),
    })
  ),
  prices: Yup.array().of(
    Yup.object({
      priceTypeId: Yup.string().required("Price Type is required"),
      unitId: Yup.string().required("Unit is required"),
      currencyId: Yup.string().required("Currency is required"),
      price: Yup.string().typeError("Price must be a number").nullable(),
    })
  ),
  // stockUnits: Yup.array().of(
  //   Yup.object({
  //     unitId: Yup.string(),
  //     capacity: Yup.number().min(0),
  //     mainUnit: Yup.boolean(),
  //     grossWeight: Yup.number().min(0),
  //     netWeight: Yup.number().min(0),
  //     coefficient: Yup.number().min(0),
  //   })
  // ),
  // warehouses: Yup.array().of(
  //   Yup.object({
  //     warehouseId: Yup.string().nullable(),
  //     minLevel: Yup.number().min(0),
  //     maxLevel: Yup.number().min(0),
  //     availableForOrder: Yup.boolean(),
  //     availableForSale: Yup.boolean(),
  //     availableForPurchase: Yup.boolean(),
  //     availableForReturn: Yup.boolean(),
  //   })
  // ),
});

export const barcodeCreateInitialValuesForStock = {
  id: "",
  name: "",
  unitId: "",
  barcodeType: "",
  colorId: "",
  sizeId: "",
};
export const barcodeCreateValidationSchemaForStock = Yup.object({
  sizeId: Yup.string().nullable(),
  colorId: Yup.string().nullable(),
  unitId: Yup.string().required("Unit is required"),
  name: Yup.string().required("Barcode is required"),
  barcodeType: Yup.string().required("Barcode Type is required"),
});

export const priceCreateInitialValuesForStock = {
  priceTypeId: "",
  unitId: "",
  currencyId: "",
  price:  "1",
};

export const priceCreateValidationSchemaForStock = Yup.object({
  priceTypeId: Yup.string().required("Price Type is required"),
  unitId: Yup.string().required("Unit is required"),
  currencyId: Yup.string().required("Currency is required"),
  price: Yup.string().nullable(),
});
