import axios from "@/lib/axios";
import { IGetDataOptions } from "@/types/api/stock-management";

const request = {
  get: async (options: IGetDataOptions, url: string) =>
    await axios.post(url, options),
  getById: async (url: string) => await axios.get(url),
  post: async (url: string, data: unknown) => await axios.post(url, data),
  patch: async (url: string, options: unknown) =>await axios.patch(url, options),
};

export default request;
