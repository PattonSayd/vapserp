import * as Yup from "yup";
import { ICustomerCreateValues } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { ECustomerBusinessType, ECustomerPartyType } from "@/enums/customer";
export const customerDefinitionInitialValues: ICustomerCreateValues = {
  code: "",
  name: "",
  tin: "",
  omvTaxTypeId: null,
  partyType:  ECustomerPartyType[ECustomerPartyType.BOTH],
  businessType: ECustomerBusinessType[ECustomerBusinessType.BUY_SELL],
  mainGroupId: "",
  subGroupId: "",
  currencyId: "",
  chainOfStores: false,
  representativeId: "",
  branches: [],
  regionId: "",
  priceTypeId: "",
  addresses: [],
  additionalDetails: [],
};
export const customerDefinitionValidationSchema = Yup.object({
  code: Yup.string().required("Code is required").max(20, "Code must be at most 20 characters"),
  name: Yup.string().required("Full Name is required").max(150, "FullName must be at most 150 characters"),
  tin: Yup.string().max(20, "Taxpayer ID must be at most 20 characters"),
  partyType: Yup.string().required("Party type is required"),
  businessType: Yup.string().required("Business type is required"),
  mainGroupId: Yup.string(),
  subGroupId: Yup.string(),
  currencyId:Yup.string().required("Currency is required"),  
  chainOfStores: Yup.boolean().required("Chain Of Stores is required"),
  representativeId: Yup.string(),
  regionId: Yup.string(),
  priceTypeId: Yup.string().required("Price Type is required"),
  omvTaxTypeId: Yup.string().nullable(),
  branches: Yup.array().when('chainOfStores', {
    is: true,
    then: (schema) => schema.min(1, "At least one branch is required when Chain Of Stores is enabled"),
    otherwise: (schema) => schema,
  }),
});
export const additionalDetailsCreateInitialValuesForCustomer = {
  keyId: "",
  detailKey: "",
  detailValue: "",
};
export const additionalDetailsCreateValidationSchemaForCustomer = Yup.object({
  keyId: Yup.string().nullable(),
  detailKey: Yup.string().required("Key is required"),
  detailValue: Yup.string().required("Value is required"),

});
export const branchCreateInitialValuesForCustomer = {
  code: "",
  name: "",
  tin: "",
  representativeId: "",
  regionId: "",
};
export const branchCreateValidationSchemaForCustomer = Yup.object({
  code: Yup.string().required("Code is required").max(20, "Code must be at most 20 characters"),
  name: Yup.string().required("Name is required").max(150, "Name must be at most 150 characters"),
  tin: Yup.string().max(20, "Taxpayer ID must be at most 20 characters"),
  representativeId: Yup.string(),
  regionId: Yup.string(),
});
export const addressCreateInitialValuesForCustomer = {
  address: "",
  country: "",
  countryId: "",
  districtId: "",
  city: "",
  cityId: "",
  street: "",
  buildingNumber: "",
  latitude: "",
  longitude: "",
  postalCode: "",
};
export const addressCreateValidationSchemaForCustomer = Yup.object({
  address: Yup.string().required("Address is required"),
  country: Yup.string(),
  countryId: Yup.string(),
  districtId: Yup.string(),
  city: Yup.string(),
  cityId: Yup.string(),
  street: Yup.string(),
  buildingNumber: Yup.string(),
  latitude: Yup.string(),
  longitude: Yup.string(),
  postalCode: Yup.string(),
});