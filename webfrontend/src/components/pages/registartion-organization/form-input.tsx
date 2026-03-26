import React from "react";
import Input from "@/components/ui/input";
import { FormInputProps } from "@/types/api/registration-organization/registration-create-organization-types";

const FormInput: React.FC<FormInputProps> = React.memo(
  ({ formik, name, label, placeholder, type = "text" }) => (
    <Input
      name={name as string}
      label={label}
      placeholder={placeholder}
      type={type}
      value={formik.values[name] as string}
      onChange={formik.handleChange}
      error={
        typeof formik.errors[name] === "string"
          ? (formik.errors[name] as string)
          : undefined
      }
      touched={formik.touched[name] === true}
      classes="!w-[400px]"
    />
  )
);

FormInput.displayName = "FormInput";

export default FormInput;
