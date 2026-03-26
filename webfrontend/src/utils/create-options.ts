import { ISelectedCurrency } from "@/types/api/stock-management/currency";
import { ISelectedUnit } from "@/types/api/stock-management/product-definition-card";

export type ICreateOptionsProps = {
  value: string;
  label: string;
};

const createOptions = <T extends Record<string, unknown>>(data: T): ICreateOptionsProps[] => {
  return Object.entries(data)
    .filter(([, value]) => typeof value === "number")
    .map(([key]) => ({
      value: key,
      label: key,
    }));
};

export const unitOptions = (units: ISelectedUnit[]) => units.map((unit) => ({ value: unit.id, label: unit.code ?? "" }));

export const currencyOptions = (currencies: ISelectedCurrency[]) => currencies.map((currency) => ({ value: currency.id, label: currency.name ?? "" }));

export default createOptions;
