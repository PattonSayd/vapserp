import axios from "@/lib/axios";
import { IGetDataOptions } from "@/types/api/request";

const request = {
  get: async (options: IGetDataOptions, url: string) => await axios.post(url, options),
  getById: async (url: string) => await axios.get(url),
  post: async (url: string, data: unknown) => await axios.post(url, data),
};

export default request;
