import request from "@/services/request";
import { createNewData } from "@/utils/create-new-data";
import { 
  IAddressCreateValues, 
  IAddress, 
  IStoreBranchApiResponse, 
  IAddressApiResponse 
} from "@/types/api/sales-management/definition-cards/address-definition-card";
import { IStockItem } from "@/types/api/stock-management";
import { IFilter } from "@/types/api/stock-management";

export const PAGE_SIZE = 30;

export const createNewAddress = async (data: IAddressCreateValues) => {
  return createNewData<IAddressCreateValues>({
    data: data,
    endpoint: "/api/address",
    successMessage: "Address created successfully!",
  });
};

export const getAllStoreBranches = async (page: number = 0, filters: IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/customer/store-branch/list");

  return (
    res?.data?.content.map((item: IStoreBranchApiResponse) => ({
      id: item.id,
      name: item.name,
      code: item.code,
      tin: item.tin,
      representative: item.representative?.fullName,
      region: item.region?.name,
      "customer.name": item.customer?.name,
    })) || []
  );
};

export const getAllAddresses = async (page: number = 0, filters: IFilter[] = []): Promise<IAddress[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/address/list");

  return (
    res?.data?.content.map((item: IAddressApiResponse) => ({
      id: item.id,
      addressNo: item.addressNo,
      customerId: item.customer?.id || "",
      customerName: item.customer?.name,
      storeBranchId: item.storeBranch?.id,
      storeBranchName: item.storeBranch?.name,
      address: item.address,
      countryId: item.country?.id || "",
      countryName: item.country?.name,
      cityId: item.city?.id || "",
      cityName: item.city?.name,
      districtId: item.district?.id,
      districtName: item.district?.name,
      street: item.street,
      buildingNumber: item.buildingNumber,
      postalCode: item.postalCode,
      latitude: item.latitude,
      longitude: item.longitude,
    })) || []
  );
};
