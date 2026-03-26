"use client";
import Timer from "./timer";
import CodeInput from "./code-input";
import ConfirmationHeader from "./confirmation-header";
import React, { useState, useEffect, useRef, useCallback } from "react";
import { useOrganizationData } from "@/store/register/organization-data";
import { reSendOtp, verifyOrResendOtp, VerifyOtpPayload } from "@/services/create-organization/otp-service";
import { NumberConfirmationCheckProps } from "@/types/api/registration-organization/number-confirmation-types";

const NumberConfirmationCheck = React.memo(
  ({ code, setCode, resetCode, onNext }: NumberConfirmationCheckProps) => {
    const [timeLeft, setTimeLeft] = useState(180);
    const [isResendActive, setIsResendActive] = useState(false);
    const [isLoading, setIsLoading] = useState(false);
    const [error, setError] = useState("");
    const inputRefs = useRef<HTMLInputElement[]>([]);
    const processedCodeRef = useRef<string>("");

    useEffect(() => {
      inputRefs.current[0]?.focus();
    }, []);

    // Timer
    useEffect(() => {
      if (timeLeft <= 0) {
        setIsResendActive(true);
        return;
      }
      const timer = setInterval(() => {
        setTimeLeft((prev) => prev - 1);
      }, 1000);

      return () => clearInterval(timer);
    }, [timeLeft]);

    // E. entered
    const handleChange = useCallback(
      (index: number, value: string) => {
        if (!/^[0-9]?$/.test(value)) return;
        const newCode = [...code];
        newCode[index] = value;
        setCode(newCode);
        if (value && index < 5) {
          inputRefs.current[index + 1]?.focus();
        }
      }, [code, setCode]
    );

    // End number enter logic
    useEffect(() => {
      const enteredCode = code.join("");
      if (enteredCode.length < 6) {
        processedCodeRef.current = "";
        return;
      }
      if (enteredCode === processedCodeRef.current || isLoading) return;

      const storeData = useOrganizationData.getState().data;
      const { id, email } = storeData;

      if (!id || !email) {
        setError("An error has occurred. The organization's data was not found. Try to start over.");
        return;
      }

      processedCodeRef.current = enteredCode;

      const verify = async () => {
        setIsLoading(true);
        setError("");
        const payload: VerifyOtpPayload = { id, email, otp: enteredCode };
        const result = await verifyOrResendOtp(payload);

        if (result.success) {
          onNext?.();
        } else {
          setError("Invalid code");
          setTimeout(() => {
            setError("");
            resetCode();
            inputRefs.current[0]?.focus();
          }, 1500);
        }
        setIsLoading(false);
      };
      verify();
    }, [code, isLoading, onNext, resetCode]); 

    // Resend otp code
    const handleResend = useCallback(async () => {
      if (!isResendActive) return;

      const storeData = useOrganizationData.getState().data;
      const { id, email } = storeData;

      if (!id || !email) {
        setError("Couldn't send the code. Try to start over.");
        return;
      }
      setIsLoading(true);
      setError("");
      // send without otpCode
      const payload: VerifyOtpPayload = { id, email };
      const result = await reSendOtp(payload);
      
      if (result.success) {
        setTimeLeft(180);
        setIsResendActive(false);
        resetCode();
        inputRefs.current[0]?.focus();
      } else {
        setError("Couldn't send the code. Try again.");
      }
      setIsLoading(false);
    }, [isResendActive, resetCode]);

    return (
      <div className="flex flex-col items-center text-center gap-10 min-h-screen py-20">
        <ConfirmationHeader />
        <div>
          <CodeInput
            code={code}
            error={error}
            inputRefs={inputRefs}
            onChange={handleChange}
            setCode={setCode}
          />
          <Timer
            timeLeft={timeLeft}
            isResendActive={isResendActive}
            onResend={handleResend}
            isLoading={isLoading}
          />
        </div>
      </div>
    );
  }
);

NumberConfirmationCheck.displayName = "NumberConfirmationCheck";
export default NumberConfirmationCheck;