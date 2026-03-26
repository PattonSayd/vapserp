export interface IFilter {
  column: string;
  value: string;
  operator: string;
}

export interface IGetDataOptions {
  globalOperator: string;
  filters: IFilter[];
  page: number;
  size: number;
}

export interface IUseInfiniteFetchProps<T> {
  pageSize?: number;
  initialFilters?: IFilter[];
  fetcher: (page?: number, filters?: IFilter[]) => Promise<T[]>;
}

export interface IcreateNewData<T> {
  data: T;
  endpoint: string;
  successMessage?: string;
}

export interface IStockItem extends Record<string, unknown> {
  id: string;
  name: string;
  code?: string;
  unitCode?: string;
}

export interface ISingleDataResponse {
  name: string;
}
