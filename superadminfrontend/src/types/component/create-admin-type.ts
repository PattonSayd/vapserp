export type AdminFormValues = {
  adminFullName: string;
  adminPassword: string;
  adminPhoneNumber: string;
};

export type CreateAdminRef = {
  getValues: () => AdminFormValues;
};

export type AdminFormInnerProps = {
  values: AdminFormValues;
};
