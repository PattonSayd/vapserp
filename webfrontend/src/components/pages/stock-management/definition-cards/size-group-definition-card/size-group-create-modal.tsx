"use client";
import React from "react";
import Modal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import { ISingleDataResponse } from "@/types/api/stock-management";
import { sizeValidationSchema } from "@/validations/stock-management/size-definiton-card";
import { createNewSizeGroup } from "@/services/stock-management/size-group-definition-card";
import { ISizeGroupCreateModalProps } from "@/types/api/stock-management/size-group-definition-card";

const SizeGroupCreateModal: React.FC<ISizeGroupCreateModalProps> = ({
  open,
  setOpen,
  onCreated,
}) => {
  const handleSubmit = async (values: ISingleDataResponse) => {
    const result = await createNewSizeGroup(values);
    if (result.success) {
      setOpen(false);
      if (onCreated) onCreated();
    }
  };

  return (
    <Modal
      open={open}
      setOpenModal={setOpen}
      title="Yeni ölçü qrupu yarat"
      onSubmit={handleSubmit}
      initialValues={{ name: "" }}
      validationSchema={sizeValidationSchema}
    >
      {() => (
        <div className="px-6 space-y-4">
          <FormikInput
            size="sm"
            name="name"
            label="Ölçü qrupu adı"
            placeholder="Adı daxil edin"
          />
        </div>
      )}
    </Modal>
  );
};

export default SizeGroupCreateModal;
