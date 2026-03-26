"use client";

import FormField from "./form-field";
import Button from "@/components/ui/button";
import { Form, Formik, FormikProps } from "formik";
import React, { useRef, useMemo, useCallback } from "react";
import { useInfiniteFetch } from "@/hooks/data-grid/use-infinite-fetch";
import { FormDataCreateRole } from "@/types/api/admin-panel/users";
import { createUser, getAllUsers, PAGE_SIZE } from "@/services/admin-panel/user-card";
import { EMPTY_FORM_DATA, INPUT_CONFIGS, useAllAutocompleteData } from "@/consts/create-user";
import { createUserValidationSchema } from "@/validations/users";

const CreateUser = () => {
  const formikRef = useRef<FormikProps<FormDataCreateRole>>(null);
  const { refetch } = useInfiniteFetch({ fetcher: getAllUsers, pageSize: PAGE_SIZE });
  const dataMap = useAllAutocompleteData();
  const [leftColumn, rightColumn] = useMemo(() => [ INPUT_CONFIGS.slice(0, 8), INPUT_CONFIGS.slice(8)], []);
  const handleReset = useCallback(() => {formikRef.current?.resetForm({ values: EMPTY_FORM_DATA })}, []);
  const handleSubmit = useCallback(async (values: FormDataCreateRole) => {
    const result = await createUser(values);
    if (result.success) {
      refetch(); 
      formikRef.current?.resetForm({ values: EMPTY_FORM_DATA });
    } 
  }, [refetch]);

  return (
    <div className="mx-auto">
      <Formik
        innerRef={formikRef}
        initialValues={EMPTY_FORM_DATA}
        validationSchema={createUserValidationSchema} 
        onSubmit={handleSubmit}
        enableReinitialize >
        {(formikProps) => (
          <Form>
            <div className="flex flex-col">
              <section className="flex justify-end gap-3">
                <Button
                  type="button"
                  onClick={handleReset}
                  classes="!px-4 !py-2 !text-xs !font-normal !text-gray-700 !bg-white !border !border-[#d1d5db] !rounded-md hover:!bg-gray-50 !transition-colors">
                  Reset to Default
                </Button>
                <Button
                  type="submit"
                  loadingText="Saving..."
                  classes="!px-4 py-2 !text-sm !font-medium text-white !bg-base-400 !rounded-md hover:!bg-base-500 !transition-colors">
                  Save
                </Button>
              </section>
              <div className="px-2 py-4">
                <div className="border border-base-200 rounded-md p-8">
                  <section className="grid grid-cols-1 lg:grid-cols-2 gap-x-20 gap-y-6">
                    <div className="flex flex-col gap-4">
                      {leftColumn.map((config) => (
                        <FormField
                          key={config.field}
                          config={config}
                          formikProps={formikProps}
                          dataMap={dataMap} /> 
                          ))}
                    </div>
                    <div className="flex flex-col gap-4">
                      {rightColumn.map((config) => (
                        <FormField
                          key={config.field}
                          config={config}
                          formikProps={formikProps}
                          dataMap={dataMap} />
                          ))}
                    </div>
                  </section>
                </div>
              </div>
            </div>
          </Form>
        )}
      </Formik>
    </div>
  );
};

CreateUser.displayName = 'CreateUser';

export default React.memo(CreateUser);