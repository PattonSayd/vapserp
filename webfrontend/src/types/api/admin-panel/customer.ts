export interface AllCustomer extends Record<string, unknown> {
  id: string;
  name: string;
  page?: number;
}
