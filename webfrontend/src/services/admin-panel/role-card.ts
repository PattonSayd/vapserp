import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { CreateRolePayload, RoleList } from "@/types/api/admin-panel/roles";

export const PAGE_SIZE = 30;
export const getAllRoles = async (page = 0): Promise<RoleList[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/admin/role/list");
  return res?.data?.content || [];
};

export const createNewRole = async (payload: CreateRolePayload) => {
  return createNewData<CreateRolePayload>({
    endpoint: "/api/admin/role",
    data: payload,
    successMessage: "Role created successfully",
  });
};
