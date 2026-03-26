"use client";
import { useField } from "formik";
import {
  FormikInputSizeClasses,
  FormikLabelSizeClasses,
} from "@/consts/size-classes";
import React, { useState, useRef, useEffect, useMemo } from "react";
import {
  FormikAutocompleteCreateProps,
  FormikMappedOption,
} from "@/types/ui/input";

const FormikAutocompleteCreate = <T extends Record<string, unknown>>({
  name,
  options,
  label,
  valueKey,
  labelKey,
  onSelect,
  onCreateNew,
  size = "md",
  labelSize = "md",
  placeholder,
  maxHeight = "300px",
  isCreateButtonVisible = true,
  onChange = () => null,
  disabled = false,
  startIcon,
  endIcon,
}: FormikAutocompleteCreateProps<T> & {
  startIcon?: React.ReactNode;
  endIcon?: React.ReactNode;
}) => {
  const [open, setOpen] = useState(false);
  const [field, meta, helpers] = useField(name);
  const containerRef = useRef<HTMLDivElement>(null);

  const mappedOptions = useMemo(
    () =>
      options.map((o) => ({
        label: String(o[labelKey] ?? ""),
        value: String(o[valueKey] ?? ""),
        raw: o,
      })),
    [options, labelKey, valueKey]
  );

  const selected = mappedOptions.find((o) => o.value === String(field.value));
  const [inputValue, setInputValue] = useState(selected?.label || "");

  useEffect(() => {
    setInputValue(selected?.label || "");
  }, [selected]);

  const filteredOptions = useMemo(
    () =>
      mappedOptions.filter((opt) =>
        opt.label.toLowerCase().includes(inputValue.toLowerCase())
      ),
    [inputValue, mappedOptions]
  );

  const showCreateBtn =
    !!inputValue &&
    !mappedOptions.some(
      (opt) => opt.label.toLowerCase() === inputValue.toLowerCase()
    );

  const handleSelect = (item: FormikMappedOption<T>) => {
    setOpen(false);
    onSelect?.(item.raw);
    setInputValue(item.label);
    helpers.setValue(item.value);
    helpers.setTouched(false);
  };

  const handleCreateNew = () => {
    if (!onCreateNew) return;
    onCreateNew(inputValue);
    helpers.setValue(inputValue);
    helpers.setTouched(true);
    setOpen(false);
  };

  useEffect(() => {
    const listener = (e: MouseEvent) => {
      if (
        open &&
        containerRef.current &&
        !containerRef.current.contains(e.target as Node)
      ) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", listener);
    return () => document.removeEventListener("mousedown", listener);
  }, [open]);

  const showError = meta.touched && !!meta.error && !inputValue;

  const handleIconClick = (e: React.MouseEvent) => {
    e.stopPropagation();
    setOpen(false);
  };

  return (
    <div className="relative w-full" ref={containerRef}>
      {label && (
        <label
          className={`font-medium text-gray-700 block mb-1 ${FormikLabelSizeClasses[labelSize]}`}
          htmlFor={name}
        >
          {label}
        </label>
      )}

      <div
        className={`flex items-center gap-2 w-full border rounded-md bg-white transition-all
          ${FormikInputSizeClasses[size]}
          ${
            showError
              ? "border-red-500 focus-within:border-red-500 focus-within:ring-red-500"
              : "border-gray-300 focus-within:border-base-500 focus-within:ring-base-500"
          }
          focus-within:ring-[1.5px] focus-within:outline-none
          ${disabled ? "bg-gray-100 cursor-not-allowed" : ""}
        `}
      >
        {startIcon && (
          <button
            type="button"
            onClick={handleIconClick}
            tabIndex={-1}
            className="text-gray-400 hover:text-gray-600"
          >
            {startIcon}
          </button>
        )}

        <input
          id={name}
          name={name}
          disabled={disabled}
          placeholder={placeholder}
          autoComplete="off"
          value={inputValue}
          onChange={(e) => {
            setInputValue(e.target.value);
            setOpen(true);
            helpers.setValue(e.target.value);
            onChange(e.target.value);
          }}
          onFocus={() => setOpen(true)}
          onBlur={() => {
            setTimeout(() => {
              if (!containerRef.current?.contains(document.activeElement)) {
                helpers.setTouched(true);
              }
            }, 100);
          }}
          className="grow bg-transparent focus:outline-none placeholder:text-gray-400 w-full py-2"
        />

        {endIcon && (
          <button
            type="button"
            onClick={handleIconClick}
            tabIndex={-1}
            className="text-gray-400 hover:text-gray-600"
          >
            {endIcon}
          </button>
        )}
      </div>

      {showError && <p className="text-xs text-red-500 mt-1">{meta.error}</p>}

      {open && (filteredOptions.length > 0 || showCreateBtn) && (
        <div
          className="absolute z-50 w-full mt-1 bg-white border border-gray-300 rounded-md shadow-lg overflow-y-auto"
          style={{ maxHeight }}
        >
          {filteredOptions.length > 0 ? (
            filteredOptions.map((opt) => (
              <div
                key={opt.value}
                className="px-2 py-1 text-sm hover:bg-base-50 cursor-pointer border-b border-gray-300 last:border-b-0"
                onClick={() => handleSelect(opt)}
              >
                {opt.label}
              </div>
            ))
          ) : (
            <div className="px-2 py-1 text-sm text-gray-500">
              No available data
            </div>
          )}
          {isCreateButtonVisible && showCreateBtn && (
            <div
              className="px-2 py-1 bg-base-50 text-base-600 text-sm hover:bg-base-50 cursor-pointer border-t border-base-200"
              onClick={handleCreateNew}
            >
              Yeni yarat
            </div>
          )}
        </div>
      )}
    </div>
  );
};

export default FormikAutocompleteCreate;
