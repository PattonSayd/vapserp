export interface BaseStepProps {
  onNext: () => void;
  onBack?: () => void;
}
export interface CreateNewOrganizationPayload {
  companyName: string;
  taxNumber: string;
  address: string;
  sector: string;
  email: string;
  phoneNumber: string;
  adminFullName: string;
  adminPassword: string;
  adminPhoneNumber: string;
}

export interface ApiErrorResponse {
  response?: {
    data?: {
      error?: {
        details?: string[];
        message?: string;
      };
    };
  };
} 