"use client";
import React from "react";
import { Formik, Form } from "formik";
import Input from "@/components/ui/input";
import { forwardRef, useImperativeHandle } from "react";
import { validationSchema } from "@/validations/create-organization/create-general";
import { CreateGeneralRef, GeneralFormValues } from "@/types/component/create-general";
import { formFieldsConfig, initialValues } from "@/consts/create-organization/create-general";

const GeneralFormInner = forwardRef<
  CreateGeneralRef,
  { values: GeneralFormValues }
>(({ values }, ref) => {
  useImperativeHandle(ref, () => ({
    getValues: () => values,
  }));

  return null;
});
GeneralFormInner.displayName = "GeneralFormInner";

const CreateGeneral = forwardRef<CreateGeneralRef>((props, ref) => {
  return (
    <Formik
      initialValues={initialValues}
      validationSchema={validationSchema}
      onSubmit={() => {}}
    >
      {({ values, handleChange, errors, touched }) => (
        <>
          <GeneralFormInner ref={ref} values={values} />

          <Form className="flex flex-col gap-2">
            {formFieldsConfig.map((item, index) => {
              if (item.type === "single") {
                const field = item.data;
                return (
                  <Input
                    key={field.name}
                    label={field.label}
                    name={field.name}
                    value={values[field.name]}
                    onChange={handleChange}
                    error={errors[field.name]}
                    touched={touched[field.name]}
                    placeholder={field.placeholder}
                    size="sm"
                    labelSize="sm"
                  />
                );
              }

              if (item.type === "pair") {
                return (
                  <div
                    key={index}
                    className="grid grid-cols-1 md:grid-cols-2 gap-6"
                  >
                    {item.data.map((field) => (
                      <Input
                        key={field.name}
                        label={field.label}
                        name={field.name}
                        value={values[field.name]}
                        onChange={handleChange}
                        error={errors[field.name]}
                        touched={touched[field.name]}
                        placeholder={field.placeholder}
                        size="sm"
                        labelSize="sm"
                      />
                    ))}
                  </div>
                );
              }

              return null;
            })}
          </Form>
        </>
      )}
    </Formik>
  );
});

CreateGeneral.displayName = "CreateGeneral";

export default React.memo(CreateGeneral);
