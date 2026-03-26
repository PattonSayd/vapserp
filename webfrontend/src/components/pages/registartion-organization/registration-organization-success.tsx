"use client";

import SuccessHeader from "./success-header";
import React, { useCallback, useMemo } from "react";
import PricingDetailsBox from "./pricing-details-box";
import SuccessMessageCard from "./success-message-card";
import { ChevronLeft, ChevronRight } from "lucide-react";
import OrganizationDetailsCard from "./organization-details-card";
import { BaseStepProps } from "@/types/api/register/register-types";
import { useOrganizationData } from "@/store/register/organization-data";
import RegistrationFooterButtons from "../registartion-organization/registration-footer-buttons";
const RegistrationOrganizationSuccess = ({ onNext, onBack }: BaseStepProps) => {
  const data = useOrganizationData((state) => state.data);

  const handleBackClick = useCallback(() => {
    onBack?.();
  }, [onBack]);

  const handleNextClick = useCallback(() => {
    onNext();
  }, [onNext]);

  const organizationData = useMemo(
    () => ({
      companyName: data?.companyName,
      email: data?.email,
      taxType: data?.taxType,
      taxNumber: data?.taxNumber,
      phoneOrganization: data?.phoneNumber,
    }),
    [data]
  );

  return (
    <div className="min-h-screen flex flex-col">
      <div className="flex-1 flex items-center justify-center">
        <div className="max-w-5xl flex flex-col lg:gap-7 md:gap-3">
          <SuccessHeader
            h1Text="Organization Created Successfully!"
            titleText="Thank you for creating your organization. Below is a summary of the details you provided."
          />{" "}
          <div className="flex flex-row justify-center gap-2">
            <SuccessMessageCard />
            <OrganizationDetailsCard data={organizationData} />
          </div>
          <PricingDetailsBox />
        </div>
      </div>
      <RegistrationFooterButtons
        backButtonText="Back to Create Organization"
        backButtonClasses="!w-82"
        backButtonIconLeft={<ChevronLeft size={18} />}
        backButtonOnClick={handleBackClick}
        nextButtonIconRight={<ChevronRight size={16} />}
        nextButtonOnClick={handleNextClick}
        parentDivParentClasses="lg:p-2"
        parentDivClasses="md:max-w-5xl"
      />
    </div>
  );
};

export default RegistrationOrganizationSuccess;
