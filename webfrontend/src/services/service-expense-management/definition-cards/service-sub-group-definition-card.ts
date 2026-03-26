
import { createNewData } from "@/utils/create-new-data";
export const createNewServiceSubGroup = async (values: {
  name: string;
  mainGroupId: string;
}) => {
  return createNewData<{ name: string; mainGroupId: string }>({
    endpoint: "/api/service-item/sub-group",
    data: values,
    successMessage: "Service Sub group created successfully!",
  });
};
