"use client";
import React from "react";
import { useField } from "formik";

interface FormikCheckBoxProps {
  name: string;
  label: string;
  disabled?: boolean;
}

const FormikCheckBox: React.FC<FormikCheckBoxProps> = ({ name, label, disabled }) => {
  const [field] = useField({ name, type: "checkbox" });

  return (
      <label className="flex items-center gap-1 cursor-pointer">
      <input
        type="checkbox"
        {...field}
        checked={field.value || false}
        disabled={disabled}
        className="w-4 h-4 border-gray-300 rounded accent-base-400"
      />
      <span className="text-xs text-gray-700">{label}</span>
    </label>
  );
};

export default FormikCheckBox;