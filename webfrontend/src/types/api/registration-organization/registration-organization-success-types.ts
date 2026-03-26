export interface SuccessHeaderProps {
  h1Text?: string;
  titleText?: string;
  icon?: boolean;
}

export interface OrganizationDetailsCardProps {
  data: {
    companyName?: string;
    email?: string;
    phoneOrganization?: string;
    taxType?: string;
    plan?: string;
    taxNumber?: string;
  };
}
