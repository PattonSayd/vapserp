import { ITableProps } from "ka-table";
import { createCols } from "@/utils/create-table-col";
import { IStockItem } from "@/types/api/stock-management";
import { ISelectedUnit, IWarehouseParameter } from "@/types/api/stock-management/product-definition-card";
import { FlattenedProduct } from "@/types/api/stock-management/product-definition-card";
import { IPriceListDefinitionCard } from "@/types/api/stock-management/price-list-definition-card";
import { FlattenedCustomer, IAdditionalDetails, ISelectedBranches } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { FlattenedService } from "@/types/api/service-expence-management/definition-cards/service-definition-card";
import { FlattenedExpense } from "@/types/api/service-expence-management/definition-cards/expense-definition-card";
import { IAddress } from "@/types/api/sales-management/definition-cards/address-definition-card";
import { ITaxItem } from "@/services/stock-management/tax";
import { IBaseDocument } from "@/types/api/document";
export const barcodeTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["barcodeType", "Type"],
    ["barcode", "Barcode"],
    ["stock.name", "Stock"],
    ["unit.name", "Unit"],
  ]);
export const colorTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["name", "Name"],
    ["hexCode", "Hex Code"],
  ]);
export const unitTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["code", "Name"],
    ["unitType", "Type"],
  ]);
export const unitTableColumnsForProductCreate: ITableProps<ISelectedUnit>["columns"] =
  createCols<ISelectedUnit>([
    ["code", "Name"],
    ["unitType", "Type"],
    ["coefficient", "Coefficient"],
    ["grossWeight", "Weight (Gross)"],
    ["netWeight", "Weight (Net)"],
    ["capacity", "Capacity"],
  ]);
export const stockTableColumns: ITableProps<FlattenedProduct>["columns"] =
  createCols<FlattenedProduct>([
    ["code", "Code"],
    ["name", "Name"],
    ["barcodes", "Barcode"],
    ["shortName", "Short Name"],
    ["mainGroupName", "Main Group Name"],
    ["subGroupName", "Sub Group Name"],
    ["categoryName", "Category"],
    ["brandName", "Brand"],
    ["manufacturerName", "Manufacturer Name"],
  ]);
export const customerTableColumns: ITableProps<FlattenedCustomer>["columns"] =
  createCols<FlattenedCustomer>([
    ["code", "Code"],
    ["name", "FullName"],
    ["partyType", "Customer Type"],
    ["mainGroup", "Main Group"],
    ["subGroup", "Sub Group"],
  ]);
export const stockUnitTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([["unitCode", "Name"]]);
export const singleColumnTable: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([["name", "Name"]]);
export const subGroupTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["mainGroupName", "Main Group Name"],
    ["name", "Sub Group Name"],
  ]);
export const warehouseTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["name", "Name"],
    ["type", "Type"],
    ["responsibilityCenterId", "Responsibility Center"],
    ["warehouseEnum", "Warehouse Enum"],
  ]);
export const priceListDefinitionCardTableColumns: ITableProps<IPriceListDefinitionCard>["columns"] =
  createCols<IPriceListDefinitionCard>([
    ["name", "Name"],
    ["expirationDate", "Expiration Date"],
    ["includeTax", "Include Tax"],
    ["calculationType", "Calculation Type"],
  ]);
export const customersTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["name", "Name"],
    ["code", "Code"],
  ]);
export const transferEntryWarehouseDocumentTableColumns = [
  { key: "lineNumber", title: "No" },
  { key: "code", title: "Code" },
  { key: "name", title: "Name" },
  { key: "quantity", title: "Count" },
  { key: "stockUnitName", title: "Unit" },
  { key: "unitPrice", title: "Value" },
  { key: "amount", title: "Amount" },
  { key: "netAmount", title: "Net Amount" },
  { key: "warehouseName", title: "Warehouse" },
  { key: "projectName", title: "Project" },
  { key: "comment", title: "Comment" },
  { key: "responsibilityCenterName", title: "Responsibility Center" },
]
export const warehouseEntryTableColumns: ITableProps<IBaseDocument>["columns"] =
  createCols<IBaseDocument>([
    ["documentSerial", "Document Serial"],
    ["documentNumber", "No"],
    ["documentType", "Document Type"],
    ["externalDocumentDate", "External Document Date"],
    ["externalDocumentNumber", "External Document Number"],
    ["totalAmount", "Total Amount"],
    ["totalQuantity", "Total Quantity"],
  ]);
export const detailsTableColumnsForCustomerCreate: ITableProps<ISelectedUnit>["columns"] =
  createCols<ISelectedUnit>([
    ["detailKey", "Key"],
    ["detailValue", "Value"],

  ]);
export const storeBranchTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["code", "Code"],
    ["name", "Name"],
    ["tin", "TIN"],
    ["representative", "Representative"],
    ["region", "Region"],
    ["customer.name", "Customer"],
  ]);
export const areaTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["code", "Code"],
    ["name", "Name"],
    ["areaType", "Type"],
    ["description", "Description"],
  ]);
export const serviceTableColumns: ITableProps<FlattenedService>["columns"] =
  createCols<FlattenedService>([
    ["name", "Name"],
    ["foreignName", "Foreign Name"],
    ["taxCode", "Tax Code"],
    ["mainGroup", "Main Group"],
    ["subGroup", "Sub Group"],
    ["unit", "Unit"],
    ["tax", "Tax"],
    ["accounting", "Accounting Code"],
  ]);
export const expenseTableColumns: ITableProps<FlattenedExpense>["columns"] =
  createCols<FlattenedService>([
    ["name", "Name"],
    ["foreignName", "Foreign Name"],
    ["taxCode", "Tax Code"],
    ["mainGroup", "Main Group"],
    ["subGroup", "Sub Group"],
    ["unit", "Unit"],
    ["tax", "Tax"],
    ["accounting", "Accounting Code"],
  ]);
export const taxTableColumns: ITableProps<IStockItem>["columns"] =
  createCols<IStockItem>([
    ["name", "Name"],
    ["taxValue", "Tax Value (%)"],
  ]);
export const taxItemTableColumns: ITableProps<ITaxItem>["columns"] =
  createCols<ITaxItem>([
    ["name", "Name"],
    ["taxValue", "Tax Value (%)"],
  ]);
export const addressTableColumns: ITableProps<IAddress>["columns"] =
  createCols<IAddress>([
    ["addressNo", "No"],
    ["address", "Address"],
    ["countryName", "Country"],
    ["cityName", "City"],
    ["districtName", "District"],
    ["street", "Street"],
    ["buildingNumber", "Building Number"],
    ["postalCode", "Postal Code"],
    ["latitude", "Latitude"],
    ["longitude", "Longitude"],
    ["storeBranchName", "Store Branch"],
  ]);
export const additionalDetailsColumns = createCols<IAdditionalDetails>([
  ["detailKey", "Key"],
  ["detailValue", "Value"],
]);
export const addressesColumns = createCols<IAddress>
  ([
    ["address", "Adress"],
    ["country.name", "Country"],
    ["city.name", "City"],
    ["district.name", "District"],
    ["street", "Street"],
    ["buildingNumber", "Building Number"],
    ["postalCode", "Postal Code"],
    ["latitude", "Latitude"],
    ["longitude", "Longitude"],
    ["storeBranch", "Store Branch"]
  ])
export const branchesColumns = createCols<ISelectedBranches>([
  ["code", "Code"],
  ["fullName", "Name"],
  ["tin", "Tin"],
  ["representative.name" as keyof ISelectedBranches, "Representative"],
  ["region.name" as keyof ISelectedBranches, "Region"],
])

export const warehouseParametersTableColumns =createCols<IWarehouseParameter>(
  [
    ["lineNumber", "No"],
    ["warehouseName", "Name"],
    ["minLevel", "Min Level"],
    ["maxLevel", "Max Level"],
    ["availableOrder", "Available Order"],
    ["availableSale", "Available Sale"],
    ["availableBuy", "Available Buy"],
    ["availableReturn", "Available Return"],
  ]);
  export const stockTableColumnsForCreateTransferEntryDocument: ITableProps<FlattenedProduct>["columns"] =
  createCols<FlattenedProduct>([
    ["code", "Code"],
    ["name", "Name"],
    ['barcodes', "Barcode"],
    ["shortName", "Short Name"],
    ["mainGroupName", "Main Group Name"],
    ["subGroupName", "Sub Group Name"],
    ["categoryName", "Category"],
    ["brandName", "Brand"],
    ["manufacturerName", "Manufacturer Name"],
  ]);