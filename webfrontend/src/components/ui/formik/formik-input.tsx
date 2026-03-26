"use client";
import { useField } from "formik";
import React, { useMemo, useState } from "react";
import { Eye, EyeOff } from "lucide-react";
import { FormikFormField } from "@/types/ui/input";
import { FormikInputSizeClasses } from "@/consts/size-classes";

const FormikInput: React.FC<FormikFormField> = ({
  name = "",
  label,
  value,
  step=1,
  endIcon,
  startIcon,
  placeholder,
  size = "xs",
  type = "text",
  className = "",
  disabled = false,
  readonly = false,
  onkeydown = () => undefined,
  formatDecimalPlaces,
}) => {
  const [showPassword, setShowPassword] = useState(false);
  const [field, meta, helpers] = useField(name);
  const isPassword = type === "password";
  const hasError = meta.touched && meta.error;
  const shouldFormatDecimal =
    type === "number" && typeof formatDecimalPlaces === "number";

  const resolvedStep = useMemo(() => {
    if (typeof step === "number") {
      return step;
    }
    if (shouldFormatDecimal) {
      if (formatDecimalPlaces === 0) {
        return 1;
      }
      const precision = 1 / Math.pow(10, formatDecimalPlaces as number);
      return Number(precision.toFixed(formatDecimalPlaces));
    }
    return undefined;
  }, [step, shouldFormatDecimal, formatDecimalPlaces]);

  const normalizeDecimalSeparator = (value: string): string => {
    return value.replace(/,/g, ".");
  };

  const handleChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    if (type === "number" && shouldFormatDecimal) {
      const normalizedValue = normalizeDecimalSeparator(event.target.value);
      const numericValue = Number(normalizedValue);
      if (normalizedValue === "" || normalizedValue === "-" || normalizedValue === ".") {
        helpers.setValue(normalizedValue);
      } else if (!Number.isNaN(numericValue)) {
        helpers.setValue(numericValue);
      } else {
        helpers.setValue(normalizedValue);
      }
    } else {
      field.onChange(event);
    }
  };

  const handleBlur = (event: React.FocusEvent<HTMLInputElement>) => {
    field.onBlur(event);
    if (!shouldFormatDecimal) {
      return;
    }
    const rawValue = normalizeDecimalSeparator(event.target.value);
    if (rawValue === "") {
      return;
    }
    const numericValue = Number(rawValue);
    if (Number.isNaN(numericValue)) {
      return;
    }
    helpers.setValue(numericValue);
  };

  const inputValue =
    value !== undefined && value !== null ? value : field.value ?? "";
  const displayValue = useMemo(() => {
    if (!shouldFormatDecimal) {
      return inputValue;
    }
    if (inputValue === "" || inputValue === null || inputValue === undefined) {
      return "";
    }
    const numericValue = Number(inputValue);
    if (Number.isNaN(numericValue)) {
      return inputValue;
    }
    return numericValue.toFixed(formatDecimalPlaces as number);
  }, [inputValue, shouldFormatDecimal, formatDecimalPlaces]);

  const toggleVisibility = () => setShowPassword(!showPassword);

  return (
    <div className="flex flex-col gap-1 h-fit w-full">
      {label && (
        <label htmlFor={name} className="text-xs font-medium text-gray-700">
          {label}
        </label>
      )}

      <div
        className={`
          flex items-center gap-2 w-full border rounded-md bg-white transition-all
          ${FormikInputSizeClasses[size]}
          ${
            hasError
              ? "border-red-500 focus-within:border-red-500 focus-within:ring-red-500"
              : "border-gray-300 focus-within:border-base-500 focus-within:ring-base-500"
          }
          focus-within:ring-[1.5px] focus-within:outline-none
          ${className}
          ${disabled ? "bg-gray-100 cursor-not-allowed" : ""}
        `}
      >
        {startIcon && <span className="text-gray-400">{startIcon}</span>}

        <input
          {...field}
          id={name}
          onKeyDown={onkeydown}
          onChange={handleChange}
          onBlur={handleBlur}
          autoComplete="off"
          disabled={disabled}
          readOnly={readonly}
          placeholder={placeholder}
          value={displayValue}
          step={resolvedStep}
          min={type === "number" ? 0 : undefined}
          type={isPassword ? (showPassword ? "text" : "password") : type}
          className="grow bg-transparent focus:outline-none placeholder:text-gray-400 w-full py-2"
        />

        {isPassword ? (
          <button
            type="button"
            onClick={toggleVisibility}
            tabIndex={-1}
            className="text-gray-400 hover:text-gray-600"
          >
            {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
          </button>
        ) : (
          endIcon && (
            <span
              className={`text-gray-400 ${
                disabled ? "cursor-not-allowed pointer-events-none" : ""
              }`}
            >
              {endIcon}
            </span>
          )
        )}
      </div>

      {hasError && (
        <div className="text-red-500 text-xs mt-1">{meta.error}</div>
      )}
    </div>
  );
};

export default FormikInput;
