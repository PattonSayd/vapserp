import React from "react";
import { FormikFormField, UniversalFormikFormProps } from "@/types/ui/input";
import {
  Formik,
  Form,
  Field,
  FieldArray,
  ErrorMessage,
  FormikProps,
} from "formik";

const renderField = (field: FormikFormField) => {
  const baseClass =
    "w-full rounded-md border border-gray-300 px-3 py-2 text-gray-800 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-transparent transition";

  switch (field.type) {
    case "textarea":
      return (
        <Field
          as="textarea"
          name={field.name}
          placeholder={field.placeholder}
          className={`${baseClass} resize-none h-24`}
        />
      );

    case "select":
      return (
        <Field
          as="select"
          name={field.name}
          multiple={field.multiple}
          className={`${baseClass} bg-white`}
        >
          <option value="">{field.multiple ? "Seçin..." : "Seçin"}</option>
          {field.options?.map((opt) => (
            <option key={opt.value.toString()} value={String(opt.value)}>
              {opt.label}
            </option>
          ))}
        </Field>
      );

    case "checkbox":
      return field.options ? (
        <FieldArray name={field.name}>
          {() => (
            <div className="flex flex-col gap-2 mt-1">
              {field.options!.map((opt) => (
                <label
                  key={opt.value.toString()}
                  className="inline-flex items-center gap-2"
                >
                  <Field
                    type="checkbox"
                    name={field.name}
                    value={String(opt.value)}
                    className="w-4 h-4 text-blue-500 border-gray-300 rounded focus:ring-2 focus:ring-blue-400"
                  />
                  <span className="text-gray-700">{opt.label}</span>
                </label>
              ))}
            </div>
          )}
        </FieldArray>
      ) : (
        <label className="inline-flex items-center gap-2 mt-1">
          <Field
            type="checkbox"
            name={field.name}
            className="w-4 h-4 text-blue-500 border-gray-300 rounded focus:ring-2 focus:ring-blue-400"
          />
          <span className="text-gray-700">{field.label}</span>
        </label>
      );

    case "radio":
      return (
        <div className="flex flex-col gap-2 mt-1">
          {field.options?.map((opt) => (
            <label
              key={opt.value.toString()}
              className="inline-flex items-center gap-2"
            >
              <Field
                type="radio"
                name={field.name}
                value={String(opt.value)}
                className="w-4 h-4 text-blue-500 border-gray-300 focus:ring-2 focus:ring-blue-400"
              />
              <span className="text-gray-700">{opt.label}</span>
            </label>
          ))}
        </div>
      );

    case "file":
      return (
        <Field name={field.name}>
          {({ form }: { form: FormikProps<unknown> }) => (
            <input
              type="file"
              name={field.name}
              multiple={field.multiple}
              className="mt-1 w-full text-gray-700"
              onChange={(event: React.ChangeEvent<HTMLInputElement>) => {
                const files = event.currentTarget.files;
                form.setFieldValue(
                  field.name,
                  field.multiple ? files : files?.[0]
                );
              }}
            />
          )}
        </Field>
      );

    case "date":
      return (
        <Field
          type="date"
          name={field.name}
          placeholder={field.placeholder}
          className={`${baseClass}`}
        />
      );

    case "switch":
      return (
        <Field
          type="checkbox"
          name={field.name}
          className="w-10 h-5 rounded-full appearance-none bg-gray-300 checked:bg-blue-500 relative cursor-pointer transition"
        />
      );

    default:
      return (
        <Field
          type={field.type}
          name={field.name}
          placeholder={field.placeholder}
          className={baseClass}
        />
      );
  }
};

export function UniversalFormikForm<T extends Record<string, unknown>>({
  fields,
  initialValues,
  validationSchema,
  onSubmit,
}: UniversalFormikFormProps<T>) {
  return (
    <Formik<T>
      initialValues={initialValues}
      validationSchema={validationSchema}
      onSubmit={onSubmit}
    >
      <Form className="space-y-4">
        {fields.map((field) => (
          <div className="flex flex-col" key={field.name}>
            {field.type !== "checkbox" && field.type !== "switch" && (
              <label
                htmlFor={field.name}
                className="text-gray-700 font-medium mb-1"
              >
                {field.label}
              </label>
            )}
            {renderField(field)}
            <ErrorMessage
              name={field.name}
              component="div"
              className="text-red-500 text-sm mt-1"
            />
          </div>
        ))}
        <div className="flex justify-end mt-2">
          <button
            type="submit"
            className="bg-base-500 hover:bg-base-600 text-sm font-semibold py-1 px-8 rounded-md transition"
          >
            Yarat
          </button>
        </div>
      </Form>
    </Formik>
  );
}
