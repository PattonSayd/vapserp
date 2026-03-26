export interface IWarehouseDefinitionCard {
  name: string;
  type: string | number;
  telNumber: string;
  address: string;
  longitude: string;
  latitude: string;
  totalArea: string;
  totalVolume: string;
  warehouseEnum: string | number;
  responsibilityCenterId?: string | null;
}
