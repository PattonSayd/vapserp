import request from "@/services/request";
import { AllUserGroup } from "@/types/api/admin-panel/user-group";

export const PAGE_SIZE = 30;
export const getAllUserGroup = async (page = 0): Promise<AllUserGroup[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/admin/user/group/list");
  return res?.data?.content || [];
};
