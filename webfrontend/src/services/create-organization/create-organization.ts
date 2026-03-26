import request from "../request";
import { toast } from "react-toastify";
import { ApiErrorResponse, CreateNewOrganizationPayload } from "@/types/api/register/register-types";

// export const createNewOrganization = async ( payload: CreateNewOrganizationPayload ) => {
//   return createNewData<CreateNewOrganizationPayload>({
//     endpoint: "/api/organization/register",
//     data: payload,
//   });
// };

// Create Organization & back (id, name)
export const createOrganizationAndGetData = async ( payload: CreateNewOrganizationPayload ) => {
  try {
    const res = await request.post("/api/organization/register", payload);

    if (!res.data.success) {
      const details = res.data.error?.details?.[0];
      const fallbackError = res.data.error?.message || "Failed to create organization.";
      toast.error(details || fallbackError);
      return { success: false, data: null };
    }

    return { success: true, data: res.data.data };
  } catch (error) {
    const apiError = error as ApiErrorResponse; 
    const details = apiError.response?.data?.error?.details?.[0];
    const fallbackError = apiError.response?.data?.error?.message || "Failed to create resource.";
    
    toast.error(details || fallbackError);
    return { success: false, data: null };
  }
};
