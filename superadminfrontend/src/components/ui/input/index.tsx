"use client";
import React, { useState } from "react";
import { Eye, EyeOff } from "lucide-react";
import { InputProps } from "@/types/ui/input";

const Input: React.FC<InputProps> = ({
  name = "",
  type = "text",
  placeholder = "Type here",
  startIcon,
  label = "",
  labelId = "",
  endIcon,
  classes = "",
  value,
  onChange,
  error,
  touched,
  size = "md",
  labelSize = "md",
  ...rest
}) => {
  const [showPassword, setShowPassword] = useState(false);
  const isPassword = type === "password";
  const hasError = touched && error;

  const toggleVisibility = () => setShowPassword(!showPassword);

  const sizeClasses: Record<string, string> = {
    xs: "h-7 px-1 text-xs",
    sm: "h-9 px-2 text-sm",
    md: "h-11 px-3 text-base",
    lg: "h-13 px-4 text-lg",
  };

  const labelSizes: Record<string, string> = {
    xs: "text-xs",
    sm: "text-sm",
    md: "text-base",
    lg: "text-lg",
  };

  return (
    <div className="flex flex-col gap-1 h-fit">
      {label && (
        <label
          className={`text-sm font-medium text-gray-700 ${labelSizes[labelSize]}`}
          htmlFor={labelId || name}
        >
          {label}
        </label>
      )}

      <div
        className={`
          flex items-center gap-2 w-full border rounded-sm bg-white transition-all
          ${sizeClasses[size]}
          ${
            hasError
              ? "border-red-500 focus-within:ring-red-500"
              : "border-base-300"
          }
          ${classes}
        `}
      >
        {startIcon && <span className="text-base-400">{startIcon}</span>}

        <input
          name={name}
          value={value}
          autoComplete="off"
          id={labelId || name}
          onChange={onChange}
          placeholder={placeholder}
          type={isPassword ? (showPassword ? "text" : "password") : type}
          className="grow bg-transparent focus:outline-none placeholder:text-base-300"
          {...rest}
        />

        {isPassword ? (
          <button
            type="button"
            onClick={toggleVisibility}
            tabIndex={-1}
            className="text-base-400 hover:text-base-600"
          >
            {showPassword ? <EyeOff size={18} /> : <Eye size={18} />}
          </button>
        ) : (
          endIcon && <span className="text-base-400">{endIcon}</span>
        )}
      </div>

      {hasError && <div className="text-red-500 text-xs mt-1">{error}</div>}
    </div>
  );
};

export default Input;
