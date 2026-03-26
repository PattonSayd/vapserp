export interface IBarcodeDefinitionCardCreateProps {
  open: boolean;
  refetchBarcode: () => void;
  setOpenModal: (open: boolean) => void;
}

export default interface IBarcodereateValues {
  barcode: string;
  stockId: string;
  unitId: string;
  colorId: string;
  sizeId: string;
  barcodeType: string | number;
}

