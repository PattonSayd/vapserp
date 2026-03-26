export interface IRequestOptions {
  page?: number;
  size?: number;
  filters?: { column: string; value: string; operator: string }[];
}
