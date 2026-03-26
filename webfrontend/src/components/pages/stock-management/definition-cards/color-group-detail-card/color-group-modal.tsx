"use client";
import React, { useEffect } from "react";
import Modal from "@/components/common/modal/form-modal";
import { IStockItem } from "@/types/api/stock-management";
import DataGridReadOnly from "@/components/common/data-grid-read-only";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { IColorGroupModalProps } from "@/types/api/stock-management/color-group-definition-card";
import {
  colorGroupInitialValues,
  colorGroupValidationSchema,
} from "@/validations/stock-management/color-group-definition-card";

const ColorGroupModal: React.FC<IColorGroupModalProps> = ({
  open,
  setOpen,
  onSubmit,
  data,
  selectedColors,
  setSelectedColors,
  setIsAddDisabled,
  isAddDisabled,
  onOpenColorModal,
  onOpenCreateModal,
}) => {
  useEffect(() => {
    if (!open) {
      setSelectedColors([]);
      setIsAddDisabled(true);
    }
  }, [open, setSelectedColors, setIsAddDisabled]);

  return (
    <Modal
      size="xl"
      open={open}
      onSubmit={onSubmit}
      setOpenModal={setOpen}
      title="Yeni rəng qrupu yarat"
      initialValues={colorGroupInitialValues}
      validationSchema={colorGroupValidationSchema}
    >
      {() => (
        <div className="px-6 space-y-4 min-h-[360px]">
          <FormikAutocompleteCreate<IStockItem>
            size="xs"
            name="name"
            valueKey="id"
            options={data ?? []}
            labelKey="name"
            label="Rəng qrupu"
            placeholder="Rəng qrupu seçin..."
            onSelect={(item) => {
              if (item.id) setIsAddDisabled(false);
            }}
            onCreateNew={onOpenCreateModal}
          />

          <DataGridReadOnly
            isAddDisabled={isAddDisabled}
            selectedItems={selectedColors}
            onAddClick={onOpenColorModal}
            
          />
        </div>
      )}
    </Modal>
  );
};

export default ColorGroupModal;
