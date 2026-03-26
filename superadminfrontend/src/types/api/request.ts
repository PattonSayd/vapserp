export interface IRequestOptions {
  page?: number;
  size?: number;
  filters?: { column: string; value: string; operator: string }[];
}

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