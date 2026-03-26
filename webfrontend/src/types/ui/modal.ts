import { FormikErrors, FormikHelpers, FormikTouched, FormikValues } from "formik";

export interface FormModalProps<T extends FormikValues> {
  open: boolean;
  title?: string;
  initialValues?: T;
  classes?: string;
  submitText?: string;
  submitButtonDisabled?: boolean;
  validationSchema?: FormikValues;
  setOpenModal: (open: boolean) => void;
  size?: "sm" | "md" | "lg" | "xl" | "full";
  onSubmit: (values: T, formikHelpers: FormikHelpers<T>) => void;
  children?: (formikProps: {
    values: T,
    errors: FormikErrors<T>;
    touched: FormikTouched<T>;
    setFieldValue?: (field: keyof T, value: FormikValues | string) => void;
  }) => React.ReactNode;
}

export interface GenericModalProps {
  open: boolean;
  title: string;
  classes?: string;
  disableSaveBtn?: boolean;
  children: React.ReactNode;
  onClick?: null | (() => void);
  setOpenModal?: (v: boolean) => void;
  size?: "sm" | "md" | "lg" | "xl" | "xxl" | "full";
  closeOnOverlayClick?: boolean;
}
