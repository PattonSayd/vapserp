import React from "react";
import * as Yup from "yup";

export type InputSize = "xs" | "sm" | "md" | "lg" | "xl" | "xxl";

export interface InputProps
  extends Omit<React.InputHTMLAttributes<HTMLInputElement>, "size"> {
  name?: string;
  label?: string;
  classes?: string;
  labelId?: string;
  placeholder?: string;
  endIcon?: React.ReactNode;
  startIcon?: React.ReactNode;
  ref?: React.Ref<HTMLInputElement>;
  error?: string;
  size?: InputSize;
  touched?: boolean;
}

// formik types
export type Option = {
  label: string;
  value: string | number | boolean;
};

export type FormikFieldType =
  | "text"
  | "email"
  | "password"
  | "number"
  | "textarea"
  | "select"
  | "checkbox"
  | "radio"
  | "date"
  | "switch"
  | "file"
  | "datetime-local";

export type FormikFormField = {
  name: string;
  step?:number,
  value?:string| number;
  label?: string;
  size?: InputSize;
  options?: Option[];
  className?: string;
  multiple?: boolean;
  disabled?: boolean;
  readonly?: boolean;
  placeholder?: string;
  type?: FormikFieldType;
  endIcon?: React.ReactNode;
  startIcon?: React.ReactNode;
  onkeydown?: (e: React.KeyboardEvent<HTMLInputElement>) => void;
  formatDecimalPlaces?: number;
  formatOnChange?: boolean;
  showOverflowValue?: boolean;
};

export type UniversalFormikFormProps<T extends Record<string, unknown>> = {
  fields: FormikFormField[];
  initialValues: T;
  validationSchema: Yup.ObjectSchema<T>;
  onSubmit: (values: T) => void | Promise<void>;
};

export interface FormikAutocompleteCreateProps<T> {
  name: string;
  options: T[];
  label?: string;
  value?: string;
  valueKey:string;
  labelKey: string;
  disabled?: boolean;
  maxHeight?: string;
  placeholder?: string;
  onSelect?: (item: T) => void;
  size?: "xs" | "sm" | "md" | "lg";
  isCreateButtonVisible?: boolean;
  onCreateNew?: (value: string) => void;
  onChange?: (value: string) => void;
}

export interface FormikMappedOption<T>  {
  label: string;
  value: string;
  raw: T;
};