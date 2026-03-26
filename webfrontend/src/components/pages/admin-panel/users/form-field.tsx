"use client";

import React from "react";
import Input from "@/components/ui/input";
import Checkbox from "@/components/ui/check-box/check-box";
import { FormFieldProps } from "@/types/api/admin-panel/users";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";

const USAGE_TYPE_OPTIONS = [ { id: 0, name: "Web" }, { id: 1, name: "Mobile" }, { id: 2, name: "Web/Mobile" } ];

const FormField: React.FC<FormFieldProps> = React.memo(({ config, formikProps, dataMap }) => {
  const { label, field, type } = config;
  const hasError = formikProps.touched[field] && formikProps.errors[field];
  
  const renderInput = () => {
    if (type === "checkbox") {
      return (
        <Checkbox
          name={field}
          label=""
          checked={formikProps.values[field] as boolean}
          onChange={(checked) => formikProps.setFieldValue(field, checked)}
          classes="!max-w-[250px]"
          IconSize="md"
          labelSize="md" />
      );
    }

    if (field === "usageType") {
      return (
        <div className="!max-w-[250px]">
          <FormikAutocompleteCreate
            name={field}
            size="xs"
            valueKey="id"
            labelKey="name"
            options={USAGE_TYPE_OPTIONS}
            placeholder="Select Usage Type"
            maxHeight="150px"
            onSelect={(item) => {formikProps.setFieldValue(field, Number(item.id))}} />
        </div>
      );
    }

    if (type === "autocomplete" && config.dataKey && config.labelKey) {
      const options = dataMap[config.dataKey] ?? [];
      return (
        <div className="!max-w-[250px]">
          <FormikAutocompleteCreate
            size="xs"
            valueKey="id"
            labelKey={config.labelKey}
            name={field}
            options={options}
            placeholder={`Select ${label}`}
            maxHeight="150px" />
        </div>
      );
    }

    return (
      <Input
        name={field}
        type={type}
        value={formikProps.values[field] as string}
        onChange={(e) => formikProps.setFieldValue(field, e.target.value)}
        classes={`!max-w-[250px] border-base-50 ${hasError ? 'border-red-500' : ''}`}
        size="xs" />
    );
  };

  const shouldShowError = hasError && type !== "autocomplete" && field !== "usageType";

  return (
    <section className="grid grid-cols-3 items-center justify-between">
      <label className="text-xs font-medium text-base-900">{label}</label>
      <div className="col-span-2">
        {renderInput()}
        {shouldShowError && (
          <div className="text-red-500 text-xs mt-1">
            {formikProps.errors[field] as string}
          </div>
        )}
      </div>
    </section>
  );
});

FormField.displayName = "FormField";

export default FormField;