import { ISelectedProductForTransferEntry } from "../document/transfer-entry-warehouse-document";

export interface IProductTableProps {
    warehouseId: string,
    selectedProducts:ISelectedProductForTransferEntry[],
    setSelectedProducts:React.Dispatch<React.SetStateAction<ISelectedProductForTransferEntry[]>>
    setCurrentEditingRow:React.Dispatch<React.SetStateAction<number | null>>,
    setOpenProductModal:React.Dispatch<React.SetStateAction<boolean>>,
    setOpenCellWarehouseModal:React.Dispatch<React.SetStateAction<boolean>>,
    setOpenCellUnitModal:React.Dispatch<React.SetStateAction<boolean>>,
    setOpenCellProjectModal:React.Dispatch<React.SetStateAction<boolean>>,
    setOpenCellResponsibilityModal:React.Dispatch<React.SetStateAction<boolean>>,
}
