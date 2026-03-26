"use client";
import React from "react";
import Modal from "@/components/common/modal/form-modal";
import { IStockItem } from "@/types/api/stock-management";
import DataGridReadOnly from "@/components/common/data-grid-read-only";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { sizeValidationSchema } from "@/validations/stock-management/size-definiton-card";
import { ISizeGroupModalProps } from "@/types/api/stock-management/size-group-definition-card";

const SizeGroupModal: React.FC<ISizeGroupModalProps> = ({
  open,
  setOpen,
  onSubmit,
  data,
  selectedSizes,
  setIsAddDisabled,
  isAddDisabled,
  onOpenSizeModal,
  onOpenCreateModal,
}) => {
  return (
    <Modal
      size="xl"
      open={open}
      setOpenModal={setOpen}
      title="Yeni ölçü qrupu yarat"
      onSubmit={onSubmit}
      initialValues={{ name: "" }}
      validationSchema={sizeValidationSchema}
    >
      {() => (
        <div className="px-6 space-y-4 min-h-[360px]">
          <FormikAutocompleteCreate<IStockItem>
            size="xs"
            name="name"
            valueKey="id"
            options={data ?? []}
            labelKey="name"
            label="Ölçü qrupu"
            placeholder="Ölçü seçin..."
            onSelect={(item) => {
              if (item.id) setIsAddDisabled(false);
            }}
            onCreateNew={onOpenCreateModal}
          />

          <DataGridReadOnly
            selectedItems={selectedSizes}
            isAddDisabled={isAddDisabled}
            onAddClick={onOpenSizeModal}
          />
        </div>
      )}
    </Modal>
  );
};

export default SizeGroupModal;
