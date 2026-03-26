import request from "@/services/request";
import { IStockItem } from "@/types/api/stock-management";
import {IAppSettings,IIndustry,} from "@/types/api/settings/app-settings";

export const getAppSettings = async (): Promise<IAppSettings> => {
  const { data: res } = await request.getById("/api/app-settings");
  return res?.data || {};
};

export const getIndustryOptions = async (): Promise<IStockItem[]> => {
  const { data: res } = await request.getById("/api/industries");
  const industries: IIndustry[] = res?.data || [];
  return industries.map((item) => ({
    id: item.displayName,
    name: item.displayName,
  }));
};

export const updateAppSettings= async (id: string, options:unknown) => {
  const { data: res } = await request.patch(`/api/app-settings/${id}`, options);
  return res
};