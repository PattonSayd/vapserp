"use client";
import React, { useEffect } from "react";
import Button from "@/components/ui/button";
import { GenericModalProps } from "@/types/ui/modal";
import { modalSizeClasses } from "@/consts/size-classes";

const GenericModal = ({
  open,
  setOpenModal = () => {},
  title,
  size = "md",
  children,
  onClick = null,
  classes = "",
  disableSaveBtn = false,
  closeOnOverlayClick = true,
}: GenericModalProps) => {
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
      className={`fixed  inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm p-4 ${classes}`}
      onClick={(e) => {
        if (!closeOnOverlayClick) return;
        if (e.target === e.currentTarget) {
          setOpenModal(false);
        }
      }}
    >
      <div
        className={`bg-white rounded-2xl shadow-lg flex flex-col transform ${sizeClasses} max-h-[90vh]`}
      >
        {/* Header */}
        {title && (
          <div className="flex justify-between items-center p-3 border-b border-base-100 rounded-t-2xl">
            <h3 className="text-md font-semibold text-gray-800">{title}</h3>
            <button type="button"
              className="cursor-pointer text-gray-500 hover:text-gray-800"
              onClick={() => setOpenModal(false)}
            >
              ✕
            </button>
          </div>
        )}
        {/* Body */}
        <div className="p-6 h-[500px] overflow-hidden">{children}</div>

        <div className="p-3 border-t border-base-100 rounded-b-2xl flex justify-end gap-3">
          <Button
            onClick={() => setOpenModal(false)}
            classes="!bg-gray-200 !text-gray-800 hover:!bg-gray-300 !py-1.5 !px-5"
          >
            Bağla
          </Button>
          {disableSaveBtn || (
            <Button
              onClick={() => (onClick ? onClick() : setOpenModal(false))}
              classes="!py-1.5 !px-5"
              type="submit"
            >
              Yadda saxla
            </Button>
          )}
        </div>
      </div>
    </div>
  );
};

export default GenericModal;
