import request from "../request";
import { createNewData } from "@/utils/create-new-data";
import {CreateOrganizationPayload,IGetAllOrganizationsResponse,IOrganization } from "@/types/api/create-organization/create-organization-types";

export const PAGE_SIZE = 30;

export const createOrganization = async (values: CreateOrganizationPayload) => {
  return createNewData({
    data: values,
    endpoint: `/api/organization/register`,
    successMessage: "Organization created successfully",
  });
};

export const getAllOrganizations = async (
  page = 0
): Promise<IGetAllOrganizationsResponse> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/organization/list");

  return {
    content: (res?.data?.content || []) as IOrganization[],
    page: res?.data?.page || {
      totalElements: 0,
      totalPages: 0,
      currentPage: page,
      pageSize: PAGE_SIZE,
    },
  };
};
