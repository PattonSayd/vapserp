"use client";
import React from "react";
import { Formik, Form } from "formik";
import Input from "@/components/ui/input";
import { forwardRef, useImperativeHandle } from "react";
import { validationSchema } from "@/validations/create-organization/create-admin";
import { formFieldsConfig, initialValues } from "@/consts/create-organization/create-admin";
import { AdminFormInnerProps, AdminFormValues, CreateAdminRef } from "@/types/component/create-admin-type";

const AdminFormInner = forwardRef<CreateAdminRef, AdminFormInnerProps>(
  ({ values }, ref) => {
    useImperativeHandle(ref, () => ({
      getValues: () => values,
    }));

    return null;
  }
);
AdminFormInner.displayName = "AdminFormInner";

const CreateAdmin = forwardRef<CreateAdminRef>((props, ref) => {
  return (
    <Formik
      initialValues={initialValues}
      validationSchema={validationSchema}
      onSubmit={() => {}}
    >
      {({ values, handleChange, errors, touched }) => (
        <>
          <AdminFormInner ref={ref} values={values} />

          <Form className="flex flex-col gap-2">
            {formFieldsConfig.map((field) => (
              <Input
                key={field.name}
                label={field.label}
                name={field.name}
                type={field.type}
                value={values[field.name as keyof AdminFormValues]}
                onChange={handleChange}
                error={errors[field.name as keyof AdminFormValues]}
                touched={touched[field.name as keyof AdminFormValues]}
              />
            ))}
          </Form>
        </>
      )}
    </Formik>
  );
});

CreateAdmin.displayName = "CreateAdmin";

export default React.memo(CreateAdmin);
