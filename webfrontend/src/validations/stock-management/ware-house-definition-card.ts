import * as Yup from "yup";
import { EWareHouseEnum, EWarehouseType } from "@/enums/where-house";

export const warehouseInitialValues = {
  name: "",
  address: "",
  latitude: "",
  totalArea: "",
  telNumber: "",
  longitude: "",
  totalVolume: "",
  responsibilityCenterId: null,
  type: EWarehouseType[EWarehouseType.MAIN],
  warehouseEnum: EWareHouseEnum[EWareHouseEnum.CONTINUE],
};

export const warehouseValidationSchema = Yup.object({
  address: Yup.string(),
  latitude: Yup.string(),
  longitude: Yup.string(),
  totalArea: Yup.string(),
  telNumber: Yup.string(),
  totalVolume: Yup.string(),
  responsibilityCenterId: Yup.string().nullable(),
  type: Yup.string().required("Type is required"),
  name: Yup.string().required("Name is required"),
  warehouseEnum: Yup.string().required("Warehouse Enum is required"),
});
