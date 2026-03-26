import request from "@/services/request";
import { toast } from "react-toastify";
import { handleApiError } from "@/utils/handle-api-error";
import { IcreateNewData } from "@/types/api/IcreateNewDataTypes";

export const createNewData = async <T>({
  endpoint,
  data,
  successMessage,
}: IcreateNewData<T>) => {
  try {
    const res = await request.post(endpoint, data);

    if (!res.data.success) {
      handleApiError(res.data.error);
      return { success: false };
    }

    if (successMessage) toast.success(successMessage);
    return { success: true };
  } catch {
    toast.error("Failed to create resource");
    return { success: false };
  }
};
