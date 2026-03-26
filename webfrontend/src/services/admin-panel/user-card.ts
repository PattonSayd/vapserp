import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { CreateUserPayload, GetAllUser } from "@/types/api/admin-panel/users";

export const PAGE_SIZE = 30;
export const getAllUsers = async (page = 0): Promise<GetAllUser[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/admin/user/list");
  return res?.data?.content || [];
};

export const createUser = async (values: CreateUserPayload) => {
  return createNewData<CreateUserPayload>({
    data: values,
    endpoint: `/api/admin/user?`,
    successMessage: "User created successfully",
  });
};
