
export type ChartType = "sales" | "returns" | "collections" | "payments";
export type Period = "today" | "week" | "month" | "year";

export interface ActivePeriodState {
  sales: Period;
  returns: Period;
  collections: Period;
  payments: Period;
}

export interface PeriodData {
  labels: string[];
  values: number[];
  quantities: number[];
  summary: {
    qty: number;
    net: number;
  };
}


  export type LineChartsType = {
    [K in ChartType]: {
      [P in Period]: PeriodData;
    };
  };