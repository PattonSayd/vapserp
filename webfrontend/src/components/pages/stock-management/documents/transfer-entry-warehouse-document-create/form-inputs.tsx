import React, { useState } from "react";
import { useFormikContext } from "formik";
import { IBaseDocument } from "@/types/api/document";
import { SquareArrowOutUpRight } from "lucide-react";
import FormikInput from "@/components/ui/formik/formik-input";
import GenericModal from "@/components/common/modal/generic-modal";
import ExistingDocumentModal from "./existings-document-modal";
import { ISelectedProductForTransferEntry } from "@/types/api/document/transfer-entry-warehouse-document";

interface IProps {
  setOpenProjectModal: (open: boolean) => void;
  setOpenWarehouseModal: (open: boolean) => void;
  setOpenResponsibilityCenterModal: (open: boolean) => void;
  setMode: React.Dispatch<React.SetStateAction<"create" | "edit">>;
  setSelectedProducts: React.Dispatch<React.SetStateAction<ISelectedProductForTransferEntry[]>>;
  setSelectedDocumentForEdit: React.Dispatch<React.SetStateAction<IBaseDocument | null>>;
  setProjectId: React.Dispatch<React.SetStateAction<string>>;
  setWarehouseId: React.Dispatch<React.SetStateAction<string>>;
  setResponsibilityCenterId: React.Dispatch<React.SetStateAction<string>>;
}

const FormInputs = ({
  setOpenResponsibilityCenterModal,
  setOpenWarehouseModal,
  setOpenProjectModal,
  setMode,
  setSelectedProducts,
  setSelectedDocumentForEdit,
}: IProps) => {
  const [openAllDocumentModal, setOpenAllDocumentsModal] = useState(false);
  const { setFieldValue } = useFormikContext<Record<string, unknown>>();

  const handleDocumentSelect = (document: IBaseDocument) => {
    
    setMode("edit");
    setSelectedDocumentForEdit(document);
    
  
    
    // Set document fields
    setFieldValue("documentSerial", document.documentSerial || "");
    setFieldValue("documentNumber", document.documentNumber ? String(document.documentNumber) : "");
    setFieldValue("documentDate", document.documentDate || "");
    setFieldValue("externalDocumentNumber", document.externalDocumentNumber || "");
    setFieldValue("externalDocumentDate", document.externalDocumentDate || "");

    // Parse products
    if (document.details && Array.isArray(document.details) && document.details.length > 0) {
      const products: ISelectedProductForTransferEntry[] = document.details.map((detail) => {
        const product: ISelectedProductForTransferEntry = {
          id: detail.id,
          productId: detail.product?.id || "",
          name: detail.product?.name || "",
          code: detail.product.code,
          lineNumber: detail.lineNumber,
          quantity: detail.quantity,
          unitPrice: detail.unitPrice,
          amount: detail.subTotal || detail.netAmount,
          subTotal: detail.subTotal,
          netAmount: detail.netAmount,
          costPrice: detail.costPrice || 0,
          stockUnitId: detail.stockUnit?.id || "",
          stockUnitName: detail.stockUnit?.name || "",
          warehouseId: detail.toWarehouse?.id || "",
          warehouseName: detail.toWarehouse?.name || "",
          toWarehouseId: detail.toWarehouse?.id || "",
          toWarehouseName: detail.toWarehouse?.name || "",
          projectId: detail.project?.id || "",
          projectName: detail.project?.name || "",
          responsibilityCenterId: typeof detail.responsibilityCenter === 'string' ? detail.responsibilityCenter : "",
          responsibilityCenterName: "",
          batchId: typeof detail.batch === 'string' ? detail.batch : "",
          expenseId: "",
          comment: detail.description || "",
          lineDescription: detail.description || "",
          serialNumbers: Array.isArray(detail.serials) ? detail.serials : [],
          colors: Array.isArray(detail.colors) ? detail.colors.map((colorId:{id:string,count:number}) => ({ id: colorId.id, count: colorId.count })) : [],
          sizes: Array.isArray(detail.sizes) ? detail.sizes.map((sizeId:{id:string,count:number}) => ({ id: sizeId.id, count: sizeId.count })) : [],
          units: []
        };
        
        return product;
      });
      
      setSelectedProducts(products);
    }
    
    setOpenAllDocumentsModal(false);
  };

  return (
    <div className="flex flex-col gap-6">
      <div
        className="grid items-start gap-3 paper"
        style={{ gridTemplateColumns: "repeat(auto-fit, minmax(160px, 1fr))" }}
      >
        <FormikInput
          name="documentSerial"
          label="Doc. Prefix"
          placeholder="Doc. Prefix"
          endIcon={
            <SquareArrowOutUpRight
              size={14}
              onClick={() => setOpenAllDocumentsModal(true)}
              className="cursor-pointer"
            />
          }
        />
        <FormikInput
          name="documentNumber"
          label="Doc. No"
          placeholder="Doc. No"
          readonly
        />
        <FormikInput name="documentDate" label="Doc. Date" type="date" />
        <FormikInput
          name="externalDocumentDate"
          label="External Doc. Date"
          type="date"
        />
        <FormikInput
          name="externalDocumentNumber"
          label="External Doc. No"
          placeholder="External Doc. No"
        />

        <FormikInput
          readonly
          name="responsibilityCenterName"
          className="!w-full"
          label="Responsibility Center"
          placeholder="Select Responsibility Center"
          endIcon={
            <SquareArrowOutUpRight
              onClick={() => setOpenResponsibilityCenterModal(true)}
              size={14}
              className="cursor-pointer"
            />
          }
        />
        <FormikInput
          readonly
          name="warehouseName"
          className="!w-full"
          label="Warehouse"
          placeholder="Select Warehouse"
          endIcon={
            <SquareArrowOutUpRight
              onClick={() => setOpenWarehouseModal(true)}
              size={14}
              className="cursor-pointer"
            />
          }
        />

        <FormikInput
          label="Project"
          placeholder="Select Project"
          readonly
          name="projectName"
          className="!w-full"
          endIcon={
            <SquareArrowOutUpRight
              onClick={() => setOpenProjectModal(true)}
              size={14}
              className="cursor-pointer"
            />
          }
        />
      </div>

      <GenericModal
        size="lg"
        disableSaveBtn
        classes="!bg-black/10"
        title="Select document"
        open={openAllDocumentModal}
        setOpenModal={setOpenAllDocumentsModal}
      >
        <ExistingDocumentModal 
          setOpenAllDocumentsModal={setOpenAllDocumentsModal} 
          onselect={handleDocumentSelect}
        />
      </GenericModal>
    </div>
  );
};

export default FormInputs;