import { Formik, Form } from "formik";
import { memo, useCallback, useMemo } from "react";
import FormikAutocompleteCreate from "@/components/ui/formik/formik-datalist";
import { PermissionFormikFieldProps, PermissionOption } from "@/types/api/admin-panel/permission-formik-field";

const PERMISSION_OPTIONS: PermissionOption[] = [
  { id: "No", name: "No" },
  { id: "Yes", name: "Yes" },
];

const PermissionFormikField = memo(({ value, onChange, moduleId, permission }: PermissionFormikFieldProps) => {
    const fieldName = `${moduleId}_${permission}`;
    const initialValues = useMemo(() => ({ [fieldName]: value }),[fieldName, value]);
    const handleSubmit = useCallback(() => {}, []);
    const handleSelect = useCallback((item: PermissionOption) => {onChange(item.name)},[onChange]);

    return (
      <Formik
        initialValues={initialValues}
        onSubmit={handleSubmit}
        enableReinitialize >
        {({ setFieldValue }) => {const handleSelectWrapper = (item: PermissionOption) => { setFieldValue(fieldName, item.name); handleSelect(item)};
         
         return (
            <Form>
              <FormikAutocompleteCreate<PermissionOption>
                size="xs"
                valueKey="id"
                labelKey="name"
                name={fieldName}
                options={PERMISSION_OPTIONS}
                placeholder="Select"
                maxHeight="50px"
                onSelect={handleSelectWrapper} />
            </Form>
          );
        }}
      </Formik>
    );
  }
);

PermissionFormikField.displayName = "PermissionFormikField";

export default PermissionFormikField;
