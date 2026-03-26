import { FormikProps } from "formik";
import { CreateNewOrganizationPayload } from "../register/register-types";

export interface OrganizationFormProps {
  onSubmit: (values: CreateNewOrganizationPayload) => void;
}

export interface FormInputProps {
  formik: FormikProps<CreateNewOrganizationPayload>;
  name: keyof CreateNewOrganizationPayload;
  label: string;
  placeholder?: string;
  type?: string;
}

export interface FieldConfig {
  name: keyof CreateNewOrganizationPayload & string;
  label: string;
  placeholder?: string;
  type?: string;
}

export type CreateOrganizationFieldsConfig = FieldConfig[];
