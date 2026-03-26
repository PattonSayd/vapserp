"use client";
import React, { useEffect } from "react";
import { FormikFormField } from "@/types/ui/input";
import { useField, useFormikContext } from "formik";

const sizeClasses: Record<string, string> = {
  xs: "h-8 px-2 text-xs",
  sm: "h-9 px-2 text-sm",
  md: "h-11 px-3 text-base",
  lg: "h-13 px-4 text-lg",
};

interface Option {
  label: string;
  value: string | number;
}

interface FormikSelectProps extends FormikFormField {
  options: Option[];
}

const FormikSelect: React.FC<FormikSelectProps> = ({
  name,
  label,
  size = "md",
  startIcon,
  endIcon,
  className = "",
  options,
}) => {
  const [field, meta] = useField(name);
  const { setFieldValue } = useFormikContext();
  const hasError = meta.touched && meta.error;

  useEffect(() => {
    if (field.value === "" && options.length > 0) {
      setFieldValue(name, options[0].value);
    }
  }, [field.value, name, options, setFieldValue]);

  return (
    <div className="flex flex-col gap-1 h-fit">
      {label && (
        <label htmlFor={name} className="text-xs font-medium text-gray-700">
          {label}
        </label>
      )}

      <div
        className={`
          flex items-center gap-2 w-full border rounded-md bg-white transition-all
          ${sizeClasses[size]}
          ${
            hasError
              ? "border-red-500 focus-within:border-red-500 focus-within:ring-red-500"
              : "border-gray-300 focus-within:border-base-500 focus-within:ring-base-500"
          }
          focus-within:ring-[1.5px] focus-within:outline-none
          ${className}
        `}
      >
        {startIcon && <span className="text-gray-400">{startIcon}</span>}

        <select
          {...field}
          id={name}
          className="grow bg-transparent focus:outline-none placeholder:text-gray-400 appearance-none"
        >
          {options.map((opt: Option) => (
            <option key={opt?.value} value={opt?.value}>
              {opt.label}
            </option>
          ))}
        </select>

        {endIcon && <span className="text-gray-400">{endIcon}</span>}
      </div>

      {hasError && (
        <div className="text-red-500 text-xs mt-1">{meta.error}</div>
      )}
    </div>
  );
};

export default FormikSelect;
