"use client";
import React from "react";
import Modal from "@/components/common/modal/form-modal";
import FormikInput from "@/components/ui/formik/formik-input";
import { ISingleDataResponse } from "@/types/api/stock-management";
import { IColorGroupCreateModalProps } from "@/types/api/stock-management/color-group-definition-card";
import { createNewColorGroup } from "@/services/stock-management/color-group-definition-card";
import { colorGroupValidationSchema } from "@/validations/stock-management/color-group-definition-card";

const ColorGroupCreateModal: React.FC<IColorGroupCreateModalProps> = ({
  open,
  setOpen,
  onCreated,
}) => {
  const handleSubmit = async (values: ISingleDataResponse) => {
    const result = await createNewColorGroup(values);
    if (result.success) {
      setOpen(false);
      if (onCreated) onCreated();
    }
  };

  return (
    <Modal
      open={open}
      setOpenModal={setOpen}
      title="Yeni rəng qrupu yarat"
      onSubmit={handleSubmit}
      initialValues={{ name: "" }}
      validationSchema={colorGroupValidationSchema}
    >
      {() => (
        <div className="px-6 space-y-4">
          <FormikInput
            size="sm"
            name="name"
            label="Rəng qrupu adı"
            placeholder="Adı daxil edin"
          />
        </div>
      )}
    </Modal>
  );
};

export default ColorGroupCreateModal;
