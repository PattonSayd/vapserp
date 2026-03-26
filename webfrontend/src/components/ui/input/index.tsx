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

  return (
    <div className="flex flex-col gap-1 h-fit">
      {label && (
        <label
          className="text-sm font-medium text-gray-700"
          htmlFor={labelId || name}
        >
          {label}
        </label>
      )}

      <div
        className={`
          flex items-center gap-2 w-full  rounded-sm bg-transparent transition-all
          ${sizeClasses[size]}
          ${
            hasError
              ? "border-red-500 focus-within:ring-red-500"
              : "border-base-300"
          }

          ${classes}
        `}
      >
            {startIcon && <span className="text-gray-400 pointer-events-none select-none">{startIcon}</span>}

        <div className="grow flex items-center">
        <input
          name={name}
          value={value}
          autoComplete="off"
          id={labelId || name}
          onChange={onChange}
          placeholder={placeholder}
          type={isPassword ? (showPassword ? "text" : "password") : type}
          className="w-full bg-transparent focus:outline-none placeholder:text-gray-400"
          {...rest}
        />
        </div>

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
          endIcon && <span className="text-gray-400">{endIcon}</span>
        )}
      </div>

      {hasError && <div className="text-red-500 text-xs mt-1">{error}</div>}
    </div>
  );
};

export default Input;
