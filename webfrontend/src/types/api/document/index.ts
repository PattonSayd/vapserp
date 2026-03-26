export interface IAuditable {
  deleted: boolean;
  createdById: string;
  createdByName: string;
}

export interface IBaseDocument
  extends Record<string, unknown> {
  id: string;
  auditable: IAuditable;
  docId: string;
  documentDate: string;
  documentNumber: number;
  documentSerial: string;
  documentType: number | string;
  externalDocumentDate: string;
  externalDocumentNumber: string;
  totalAmount: number;
  totalQuantity: number;
}
