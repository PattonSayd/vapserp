"use client";
import { PRICE_NOTE } from "./mock-data";
import React, { useCallback } from "react";
import { ChevronRight } from "lucide-react";
import { useRouter } from "next/navigation";
import SuccessHeader from "./success-header";
import TrialPeriodInfo from "./trial-period-info";
import PaymentSuccessOrganization from "./payment-success-card";
import { useOrganizationData } from "@/store/register/organization-data";
import RegistrationFooterButtons from "../registartion-organization/registration-footer-buttons";

const RegistrationPaymentSuccess = () => {
  const data = useOrganizationData((state) => state.data);
  const router = useRouter();

  const nextButton = useCallback(() => {
    router.push("/");
  }, [router]);

  return (
    <div className="min-h-screen flex items-center justify-center">
      <div className="w-full">
        <div className="max-w-6xl w-full mx-auto md:p-12 lg:p-2 flex flex-col gap-4">
          <SuccessHeader
            icon
            h1Text="Successfully Payed"
            titleText="Thank you for creating your organization. Below is a summary of the details you provided."
          />
          <PaymentSuccessOrganization data={data} />
          <TrialPeriodInfo priceNote={PRICE_NOTE.priceNote} />
        </div>
        <RegistrationFooterButtons
          nextButtonOnClick={nextButton}
          nextButtonIconRight={<ChevronRight size={17} />}
          parentDivParentClasses="lg:px-2"
        />
      </div>
    </div>
  );
};

export default RegistrationPaymentSuccess;
