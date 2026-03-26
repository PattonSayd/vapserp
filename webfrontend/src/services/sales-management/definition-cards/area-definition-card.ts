
import { createNewData } from "@/utils/create-new-data";
import { IAreaCreateValues } from "@/types/api/sales-management/definition-cards/area-definition-card";

export const PAGE_SIZE = 50;

export const createNewArea = async (values: IAreaCreateValues) => {
  return createNewData<IAreaCreateValues>({
    data: values,
    endpoint: "/api/area",
    successMessage: "Area created successfully!",
  });
};

