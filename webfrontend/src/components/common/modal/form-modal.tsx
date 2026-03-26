"use client";
import React, { useEffect } from "react";
import Button from "@/components/ui/button";
import { FormModalProps } from "@/types/ui/modal";
import { Formik, Form, FormikValues } from "formik";
import { modalSizeClasses } from "@/consts/size-classes";

const FormModal = <T extends FormikValues>({
  open,
  setOpenModal,
  title,
  children,
  classes,
  onSubmit,
  size = "md",
  initialValues,
  submitButtonDisabled = false,
  validationSchema,
  submitText = "Yarat",
}: FormModalProps<T>) => {
  useEffect(() => {
    if (!open) return;
    const handleEsc = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpenModal(false);
    };
    window.addEventListener("keydown", handleEsc);
    return () => window.removeEventListener("keydown", handleEsc);
  }, [open, setOpenModal]);

  const sizeClasses = modalSizeClasses[size];

  if (!open) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm"
      onClick={() => setOpenModal(false)}
    >
      <div
        className={`bg-white rounded-2xl shadow-lg flex flex-col transform ${sizeClasses} max-h-[90vh]`}
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        {title && (
          <div className="flex justify-between items-center p-3 border-b bg-gray-50 rounded-t-2xl">
            <h3 className="text-md font-semibold text-gray-800">{title}</h3>
            <button
              className="cursor-pointer text-gray-500 hover:text-gray-800"
              onClick={() => setOpenModal(false)}
            >
              ✕
            </button>
          </div>
        )}

        {/* Formik Form */}
        <Formik<T>
          initialValues={initialValues as T}
          validationSchema={validationSchema}
          onSubmit={async (values, helpers) => {
            await onSubmit(values, helpers);
          }}
        >
          {({ values, setFieldValue, errors, touched }) => (
            <Form className={`flex flex-col flex-1 py-4 ${classes}`}>
              {/* Children */}
              <div className="max-h-[500px] overflow-y-auto">
                {children &&
                  children({ values, errors, touched,
                    setFieldValue: (
                      field: keyof T,
                      value: FormikValues | string
                    ) => setFieldValue(field as string, value),
                  })}
              </div>

              {/* Footer */}
              <div className="flex justify-end gap-3 mt-4 border-t p-3 pb-0 bg-gray-50 rounded-b-2xl sticky bottom-0">
                <Button
                  classes="!bg-gray-200 !text-gray-800 hover:!bg-gray-300 !py-1.5 !px-5"
                  type="button"
                  onClick={() => setOpenModal(false)}
                >
                  Bağla
                </Button>
                <Button
                  type="submit"
                  disabled={submitButtonDisabled}
                  classes={` !py-1.5 !px-5 ${
                    submitButtonDisabled ? "opacity-50" : "opacity-100"
                  }`}
                >
                  {submitText}
                </Button>
              </div>
            </Form>
          )}
        </Formik>
      </div>
    </div>
  );
};

const MemoModal = React.memo(FormModal) as typeof FormModal;
export default MemoModal;
