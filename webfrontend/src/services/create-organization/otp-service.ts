import { createNewData } from "@/utils/create-new-data";

export interface VerifyOtpPayload {
  id: string;
  email: string;
  otp?: string;
}

export const verifyOrResendOtp = async (payload: VerifyOtpPayload) => {
  return createNewData({
    endpoint: "/api/organization/verify",
    data: payload,
  });
};

export const reSendOtp = async (payload: VerifyOtpPayload) => {
  return createNewData({
    endpoint: "/api/organization/resend-otp",
    data: payload,
    successMessage: "A new code has been sent to your email.",
  });
};
