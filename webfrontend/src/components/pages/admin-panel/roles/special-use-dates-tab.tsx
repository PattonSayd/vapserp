"use client";
import Input from "@/components/ui/input";
import { Formik, Form, FormikHelpers } from "formik";
import React, { useCallback, useMemo, memo } from "react";
import FormikInput from "@/components/ui/formik/formik-input";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { DropdownOption, FieldName, SpecialUseDatesTabFormData } from "@/types/api/admin-panel/roles";

const dropdownOptions: Record<FieldName, DropdownOption[]> = {
  ownRecords: [
    { id: "custom-1", name: "General settings apply" },
    { id: "custom-2", name: "Specific dates are valid" },
    { id: "custom-3", name: "Allow backdated operations up to given number days" },
  ],
  recordsOfUsers: [
    { id: "all-dates", name: "General settings apply" },
    { id: "limited-dates", name: "Specific dates are valid" },
    { id: "custom-validation", name: "Allow backdated operations up to given number days" },
  ],
  otherRecords: [
    { id: "restrict-backdated", name: "General settings apply" },
    { id: "allow-all", name: "Specific dates are valid" },
    { id: "custom-restrictions", name: "Allow backdated operations up to given number days" },
  ],
};

const fieldConfigs = [
  { name: "ownRecords" as FieldName, label: "Own records", placeholder: "Select own records setting" },
  { name: "recordsOfUsers" as FieldName, label: "Records of users in the same group", placeholder: "Select records of users setting" },
  { name: "otherRecords" as FieldName, label: "Other records", placeholder: "Select other records setting" },
];

const initialValues: SpecialUseDatesTabFormData = {
  ownRecords: "",
  recordsOfUsers: "",
  otherRecords: "",
  startDate: "",
  endDate: "",
  numberOfDays: "",
  ownRecordsOption: "",
  recordsOfUsersOption: "",
  otherRecordsOption: "",
  ownRecordsStartDate: "",
  ownRecordsEndDate: "",
  ownRecordsNumberOfDays: "",
  recordsOfUsersStartDate: "",
  recordsOfUsersEndDate: "",
  recordsOfUsersNumberOfDays: "",
  otherRecordsStartDate: "",
  otherRecordsEndDate: "",
  otherRecordsNumberOfDays: "",
};

const SpecialUseDatesTab = () => {
  const handleCreateNew = useCallback((field: string) => (value: string) => { console.log(`Creating new ${field}:`, value)}, []);
  const handleSelect = useCallback((field: FieldName) => (item: DropdownOption) => {console.log(`Selected ${field}:`, item)}, []);
  const handleFormChange = useCallback((field: keyof SpecialUseDatesTabFormData, value: string, setFieldValue: (field: string, value: unknown) => void) => {setFieldValue(field, value)}, []);
  const getSelectedOption = useCallback((values: SpecialUseDatesTabFormData, fieldName: FieldName) => {
      switch (fieldName) {
        case "ownRecords": return values.ownRecordsOption;
        case "recordsOfUsers": return values.recordsOfUsersOption;
        case "otherRecords": return values.otherRecordsOption;
        default: return "" 
      }}, []);

  const renderAdditionalComponent = useCallback(
    (fieldName: FieldName, values: SpecialUseDatesTabFormData, setFieldValue: FormikHelpers<SpecialUseDatesTabFormData>["setFieldValue"]) => {
      const selectedOption = getSelectedOption(values, fieldName);
      
      if (selectedOption === "Specific dates are valid") {
        return (
          <section className="min-w-[300px] flex gap-2">
            <div className="flex flex-col gap-1">
              <FormikInput name="startDate" label="Start Date" type="date" />
            </div>
            <div className="flex flex-col gap-1">
              <FormikInput name="endDate" label="End Date" type="date" />
            </div>
          </section>
        );
      } else if (selectedOption === "Allow backdated operations up to given number days") {
        return (
          <div className="min-w-[200px]">
            <label className="block text-xs font-medium">Number of Days</label>
            <Input
              size="xs"
              type="text"
              name={`${fieldName}NumberOfDays`}
              labelId={`${fieldName}NumberOfDays`}
              value={values[`${fieldName}NumberOfDays` as keyof SpecialUseDatesTabFormData] as string}
              placeholder="Enter days"
              onChange={(e) => handleFormChange(`${fieldName}NumberOfDays` as keyof SpecialUseDatesTabFormData, e.target.value, setFieldValue)}
              classes="md:max-w-[450px] lg:!max-w-[175px] !px-2 !py-1 !bg-background !border-gray-300 !border !border-input !rounded-md !focus:outline-none !focus:ring-2 !focus:ring-ring !focus:border-ring !text-xs !text-foreground" />
          </div>
        );
      }
      return null;
    }, [getSelectedOption, handleFormChange]
  );

  const memoizedFieldConfigs = useMemo(() => fieldConfigs, []);

  return (
    <div className="border border-gray-200 rounded-lg overflow-hidden py-6 px-8 min-h-72">
      <Formik
        initialValues={initialValues}
        onSubmit={(values) => {console.log("Form submitted:", values)}} >
        {({ setFieldValue, values }) => (
          <Form className="space-y-2">
            {memoizedFieldConfigs.map(({ name, label, placeholder }) => (
              <section
                key={name}
                className="flex md:flex-col md:gap-2 lg:flex-row lg:items-start lg:gap-20" >
                <div className="flex-1 max-w-md">
                  <FormikAutocompleteCreate<DropdownOption>
                    size="xs"
                    valueKey="id"
                    labelKey="name"
                    name={name}
                    options={dropdownOptions[name]}
                    label={label}
                    placeholder={placeholder}
                    maxHeight="150px"
                    onCreateNew={handleCreateNew(name)}
                    onSelect={(item) => {
                      const optionField = `${name}Option` as keyof SpecialUseDatesTabFormData;
                      setFieldValue(optionField, item.name); handleSelect(name)(item);
                    }} />
                </div>
                {renderAdditionalComponent(name, values, setFieldValue)}
              </section>
            ))}
          </Form>
        )}
      </Formik>
    </div>
  );
};

export default memo(SpecialUseDatesTab);
