import { createNewData } from "@/utils/create-new-data";
import { ICreateSizeGroupSubmitProps } from "@/types/api/stock-management/size-group-definition-card";

export const createNewSizeDetailGroup = async (
  values: ICreateSizeGroupSubmitProps
) => {
  return createNewData<ICreateSizeGroupSubmitProps>({
    data: values,
    endpoint: "/api/stock/size-group-detail",
    successMessage: "Ölçü qrupu detalları yaradıldı!",
  });
};
