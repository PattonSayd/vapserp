import FormInput from "./form-input";
import React, { useCallback } from "react";
import { Formik, Form, FormikProps } from "formik";
import { CREATE_ORGANIZATION_ALL_FIELDS_CONFIG } from "./mock-data";
import { CreateNewOrganizationPayload } from "@/types/api/register/register-types";
import { createOrganizationValidationSchema, createOrganizationInitialValues } from "@/validations/register";
import { OrganizationFormProps } from "@/types/api/registration-organization/registration-create-organization-types";

const OrganizationForm = React.memo(
  React.forwardRef<
    FormikProps<CreateNewOrganizationPayload>,
    OrganizationFormProps
  >(({ onSubmit }, ref) => {
    const handleSubmit = useCallback(
      (values: CreateNewOrganizationPayload) => {
        onSubmit(values);
      }, [onSubmit]
    );

    return (
      <Formik
        innerRef={ref}
        initialValues={createOrganizationInitialValues}
        validationSchema={createOrganizationValidationSchema}
        onSubmit={handleSubmit}
      >
        {(formik) => {
          return (
            <Form id="organization-form" className="space-y-6">
              <div className="grid grid-cols-1 lg:grid-cols-2 md:grid-cols-1 gap-6">
                {CREATE_ORGANIZATION_ALL_FIELDS_CONFIG.map((field) => (
                  <FormInput
                    key={field.name}
                    formik={formik}
                    name={field.name}
                    label={field.label}
                    placeholder={field.placeholder}
                    type={field.type}
                  />
                ))}
              </div>
            </Form>
          );
        }}
      </Formik>
    );
  })
);

OrganizationForm.displayName = "OrganizationForm";

export default OrganizationForm;
