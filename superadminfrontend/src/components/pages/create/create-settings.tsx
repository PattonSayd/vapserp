"use client";

import React from 'react';
import { Formik } from "formik";
import Input from "@/components/ui/input";
import BrandColorPicker from "./brand-color-picker";
import { forwardRef, useImperativeHandle, useRef } from "react";
import { useInfiniteFetch } from '@/hooks/data-grid/use-infinite-fetch';
import { SettingsFormValues } from "@/types/component/create-settings-type";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { validationSchema } from "@/validations/create-organization/create-settings";
import { getAllDefaultCurrency, PAGE_SIZE } from "@/services/default-currency/default-currency";
import { initialValues, inputOnlyRowsConfig } from "@/consts/create-organization/create-settings";

const CreateSettings = forwardRef((props, ref) => {
  const formikValuesRef = useRef<SettingsFormValues | null>(null);

  const { data } = useInfiniteFetch({
    fetcher: getAllDefaultCurrency,
    pageSize: PAGE_SIZE,
  });

  useImperativeHandle(ref, () => ({
    getValues: () => formikValuesRef.current,
  }));

  return (
    <Formik
      initialValues={initialValues}
      validationSchema={validationSchema}
      onSubmit={() => {}}
    >
      {({ values, handleChange, errors, touched, handleSubmit }) => {
        formikValuesRef.current = values;

        return (
          <form onSubmit={handleSubmit} className="flex flex-col gap-2">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              <FormikAutocompleteCreate
                name="defaultCurrency"
                label="Default Currency"
                size="sm"
                labelSize="sm"
                valueKey="id"
                labelKey="defaultCurrency"
                options={data}
                placeholder="Select a currency"
                maxHeight="150px"
              />

              <Input
                label="Decimal Precision"
                name="decimalPrecision"
                value={values.decimalPrecision}
                onChange={handleChange}
                error={errors.decimalPrecision}
                touched={touched.decimalPrecision}
                placeholder="2"
                size="sm"
                labelSize="sm"
              />
            </div>

            {inputOnlyRowsConfig.map((row, rowIndex) => {
              if (row.type === 'pair') {
                return (
                  <div key={rowIndex} className="grid grid-cols-1 md:grid-cols-2 gap-6">
                    {row.fields.map((field) => (
                      <Input
                        key={field.name}
                        label={field.label}
                        name={field.name}
                        value={values[field.name as keyof SettingsFormValues]}
                        onChange={handleChange}
                        error={errors[field.name as keyof SettingsFormValues]}
                        touched={touched[field.name as keyof SettingsFormValues]}
                        placeholder={field.placeholder}
                        size="sm"
                        labelSize="sm"
                      />
                    ))}
                  </div>
                );
              }

              if (row.type === 'single') {
                const field = row.fields[0];
                return (
                  <Input
                    key={field.name}
                    label={field.label}
                    name={field.name}
                    value={values[field.name as keyof SettingsFormValues]}
                    onChange={handleChange}
                    error={errors[field.name as keyof SettingsFormValues]}
                    touched={touched[field.name as keyof SettingsFormValues]}
                    placeholder={field.placeholder}
                    size="sm"
                    labelSize="sm"
                  />
                );
              }

              return null;
            })}

            <div className="mt-5">
              <BrandColorPicker
                name="brandColor"
                value={values.brandColor}
                onChange={handleChange}
                error={errors.brandColor}
                touched={touched.brandColor}
              />
            </div>
          </form>
        );
      }}
    </Formik>
  );
});

CreateSettings.displayName = "CreateSettings";

export default React.memo(CreateSettings);