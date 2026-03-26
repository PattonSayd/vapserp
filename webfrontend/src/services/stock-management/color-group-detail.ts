import { IColorGroupFormValues } from "@/types/api/stock-management/color-group-definition-card";
import { createNewData } from "@/utils/create-new-data";

export const createNewColorDetailGroup = async (
  values: IColorGroupFormValues
) => {
  return createNewData<IColorGroupFormValues>({
    data: values,
    endpoint: "/api/color-group-details",
    successMessage: "Rəng qrupu detalları yaradıldı!",
  });
};
