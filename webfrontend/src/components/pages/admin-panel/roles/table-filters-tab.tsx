"use client";
import { Formik, Form } from "formik";
import { memo, useCallback, useMemo } from "react";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import type { DropdownOption, DropdownOptions, FormFieldConfig, FormFieldProps, FormFieldsColumnProps, TableFiltersFormData } from "@/types/api/admin-panel/roles";

const DROPDOWN_OPTIONS: DropdownOptions = {
  warehouses: [
    { id: "warehouse-1", name: "Warehouse 1" },
    { id: "warehouse-2", name: "Warehouse 2" },
    { id: "warehouse-3", name: "Warehouse 3" },
  ],
  bankGroups: [
    { id: "bank-1", name: "Bank Group 1" },
    { id: "bank-2", name: "Bank Group 2" },
    { id: "bank-3", name: "Bank Group 3" },
  ],
  suborganizationGroups: [
    { id: "sub-1", name: "Sub Org 1" },
    { id: "sub-2", name: "Sub Org 2" },
    { id: "sub-3", name: "Sub Org 3" },
  ],
  customerGroups: [
    { id: "customer-1", name: "VIP Customers" },
    { id: "customer-2", name: "Regular Customers" },
    { id: "customer-3", name: "Corporate Customers" },
  ],
  cashboxGroups: [
    { id: "cash-1", name: "Cash Group 1" },
    { id: "cash-2", name: "Cash Group 2" },
    { id: "cash-3", name: "Cash Group 3" },
  ],
};

const INITIAL_VALUES: TableFiltersFormData = {
  warehouse: "",
  bank: "",
  subOrganization: "",
  customer: "",
  cashbox: "",
  project: "",
};
const FORM_FIELD_CONFIGS: Readonly<FormFieldConfig[]> = [
  { name: "warehouse", optionsKey: "warehouses", label: "Available Warehouse (s)", placeholder: "Select a warehouse"},
  { name: "subOrganization",optionsKey: "suborganizationGroups",label: "Available Sub Organization (s)",placeholder: "Select a sub organization"},
  { name: "cashbox", optionsKey: "cashboxGroups", label: "Available CashBox (s)", placeholder: "Select a cashbox"},
  { name: "bank", optionsKey: "bankGroups", label: "Available Bank (s)", placeholder: "Select a bank"},
  { name: "customer", optionsKey: "customerGroups", label: "Available Customer (s)", placeholder: "Select a customer"},
  { name: "project", optionsKey: "cashboxGroups", label: "Available Project", placeholder: "Select a project"},
];
const FormField = memo(
  ({ fieldConfig, onCreateNew, onSelect }: FormFieldProps) => {
    const { name, optionsKey, label, placeholder } = fieldConfig;
    const handleCreateNew = useCallback((value: string) => onCreateNew(name, value),[name, onCreateNew]);
    const handleSelect = useCallback((item: DropdownOption) => onSelect(name, item),[name, onSelect]);
    const fieldOptions = useMemo(() => DROPDOWN_OPTIONS[optionsKey],[optionsKey]);

    return (
      <div className="space-y-2">
        <FormikAutocompleteCreate
          size="xs"
          valueKey="id"
          labelKey="name"
          name={name}
          options={fieldOptions}
          label={label}
          placeholder={placeholder}
          maxHeight="150px"
          onCreateNew={handleCreateNew}
          onSelect={handleSelect} />
      </div>
    );
  }
);

FormField.displayName = "FormField";

const FormFieldsColumn = memo(
  ({ fields, onCreateNew, onSelect }: FormFieldsColumnProps) => (
    <section className="space-y-6">
      {fields.map((fieldConfig) => (
        <FormField
          key={fieldConfig.name}
          fieldConfig={fieldConfig}
          onCreateNew={onCreateNew}
          onSelect={onSelect} />
      ))}
    </section>
  )
);

FormFieldsColumn.displayName = "FormFieldsColumn";
const TableFiltersTab = () => {
  const handleSubmit = useCallback((values: TableFiltersFormData) => {console.log("Form submitted:", values)}, []);
  const handleCreateNew = useCallback((fieldName: string, value: string) => {console.log(`Creating new ${fieldName}:`, value)}, []);
  const handleSelect = useCallback((fieldName: string, item: DropdownOption) => {console.log(`Selected ${fieldName}:`, item)}, []);
  const formikProps = useMemo(() => ({ initialValues: INITIAL_VALUES, onSubmit: handleSubmit }), [handleSubmit]);
  const [leftColumnFields, rightColumnFields] = useMemo(() => {
    const left = FORM_FIELD_CONFIGS.slice(0, 3);
    const right = FORM_FIELD_CONFIGS.slice(3);
    return [left, right];
  }, []);

  return (
    <section className="border border-gray-200 rounded-lg overflow-hidden py-6 px-8 min-h-72">
      <Formik {...formikProps}>
        <Form>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 min-h-72">
            <FormFieldsColumn
              fields={leftColumnFields}
              onCreateNew={handleCreateNew}
              onSelect={handleSelect} />
            <FormFieldsColumn
              fields={rightColumnFields}
              onCreateNew={handleCreateNew}
              onSelect={handleSelect} />
          </div>
        </Form>
      </Formik>
    </section>
  );
};

export default memo(TableFiltersTab);
