"use client";
import React from "react";
import { useField } from "formik";
import { FormikFormField } from "@/types/ui/input";
import { FormikInputSizeClasses } from "@/consts/size-classes";

const FormikPhoneInput: React.FC<FormikFormField> = ({
  name,
  label,
  placeholder = "(XXX) XXX-XXXX",
  size = "xs",
  className = "",
  disabled = false,
  readonly = false,
}) => {
  const [field, meta, helpers] = useField(name);
  const hasError = meta.touched && meta.error;

  const formatPhone = (value: string) => {
    const digits = value.replace(/\D/g, "").slice(0, 10); // Keep only digits, limit to 10
    const part1 = digits.slice(0, 3);
    const part2 = digits.slice(3, 6);
    const part3 = digits.slice(6, 10);

    if (digits.length > 6) return `(${part1}) ${part2}-${part3}`;
    if (digits.length > 3) return `(${part1}) ${part2}`;
    if (digits.length > 0) return `(${part1}`;
    return "";
  };

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const formatted = formatPhone(e.target.value);
    helpers.setValue(formatted);
  };

  return (
    <div className="flex flex-col gap-1 h-fit w-full">
      {label && (
        <label htmlFor={name} className="text-sm font-medium text-gray-700">
          {label}
        </label>
      )}

      <input
        {...field}
        id={name}
        autoComplete="off"
        disabled={disabled}
        readOnly={readonly}
        placeholder={placeholder}
        value={field.value}
        onChange={handleChange}
        className={`
          ${FormikInputSizeClasses[size]}
          border rounded-md bg-white px-3 py-2 transition-all
          ${hasError
            ? "border-red-500 focus:border-red-500 focus:ring-red-500"
            : "border-gray-300 focus:border-base-500 focus:ring-base-500"}
          focus:outline-none focus:ring-1
          ${className}
          ${disabled ? "bg-gray-100 cursor-not-allowed" : ""}
        `}
      />

      {hasError && <div className="text-red-500 text-xs mt-1">{meta.error}</div>}
    </div>
  );
};

export default FormikPhoneInput;
