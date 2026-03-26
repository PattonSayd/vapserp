import { EUnitType } from "@/enums/unit-types";

export interface IUnitType {
  code: string;
  unitType: string | number;
}

export interface IUnit {
  id: string;
  code: string;
  unitType: EUnitType;
  auditable: {
    deleted: boolean;
    createdById: string;
    createdByName: string;
  };
}

export interface IStockUnit extends Record<string, unknown> {
  id: string;
  name: string;
  code?: string;
  unitCode?: string;
}