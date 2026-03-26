"use client";
import PaymentForm from "./payment-form";
import OrderSummary from "./order-summary";
import React, { useCallback } from "react";
import { BaseStepProps } from "@/types/api/register/register-types";

const RegistrationPaymentInformation = ({ onNext }: BaseStepProps) => {
  const handleSubmit = useCallback(
    (e?: React.FormEvent) => {
      e?.preventDefault();
      onNext();
    },
    [onNext]
  );

  return (
    <div className="min-h-screen py-3">
      <div className="mx-auto grid grid-cols-1 lg:grid-cols-3 gap-0 lg:min-w-5xl md:max-w-2xl">
        <PaymentForm onSubmit={handleSubmit} />
        <OrderSummary onSubmit={handleSubmit} />
      </div>
    </div>
  );
};

export default RegistrationPaymentInformation;
