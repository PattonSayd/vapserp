import { EIncludeTax, EOperator } from "@/enums/price-type-list";

export interface IPriceListDefinitionCard {
  id?: string;
  name?: string;
  value?: number | null;
  includeTax?: EIncludeTax;
  priceTypeExpression?: null;
  priceType?: string | null;
  operatorEnum?: EOperator | null;
  expirationDate?: string | null;
  calculationType?: string | number;
}


export interface IPriceListExpression {
  ctPriceTypeId: string | null;
  operatorEnum: EOperator | null;
  value: number | null;
}

export interface ICreatePriceListPayload {
  name: string | null;
  includeTax: boolean;
  expirationDate: string | null; 
  calculationType: string | number | null;
  expression: IPriceListExpression | null;
}
