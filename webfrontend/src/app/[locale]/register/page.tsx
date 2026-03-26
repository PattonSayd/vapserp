"use client";

import { ToastContainer } from "react-toastify";
import { useState, useCallback, useMemo } from "react";
import ParticlesBg from "@/components/pages/login/particles-bg";
import NumberConfirmation from "@/components/pages/registartion-organization/number-confirmation";
import RegistrationChooseModules from "@/components/pages/registartion-organization/registration-choose-modules";
import RegistrationPaymentSuccess from "@/components/pages/registartion-organization/registration-payment-success";
import RegistrationPaymentInformation from "@/components/pages/registartion-organization/registration-payment-information";
import RegistrationCreateOrganization from "@/components/pages/registartion-organization/registration-create-organization";
import RegistrationOrganizationSuccess from "@/components/pages/registartion-organization/registration-organization-success";

const RegisterPage = () => {
  const [activeTabIndex, setActiveTabIndex] = useState(0);
  const handleNext = useCallback(() => {
    setActiveTabIndex((prev) => Math.min(prev + 1, 5));
  }, []);

  const handleBack = useCallback(() => {
    setActiveTabIndex((prev) => Math.max(prev - 1, 0));
  }, []);

  const tabs = useMemo(
    () => [
      { id: 0, component: <RegistrationCreateOrganization onNext={handleNext} /> },
      { id: 1, component: <NumberConfirmation onNext={handleNext} /> },
      { id: 2, component: <RegistrationOrganizationSuccess onNext={handleNext} onBack={handleBack} /> },
      { id: 3, component: <RegistrationChooseModules onNext={handleNext} onBack={handleBack} /> },
      { id: 4, component: <RegistrationPaymentInformation onNext={handleNext} /> },
      { id: 5, component: <RegistrationPaymentSuccess /> },
    ], [handleNext, handleBack]
  );
  return (
    <div className="flex items-center justify-center relative bg-base-500 w-full">
      <ParticlesBg />
      <div className="flex flex-col bg-base-50 w-full">
        {tabs.find((tab) => tab.id === activeTabIndex)?.component}
        <ToastContainer
          draggable
          closeOnClick
          pauseOnHover
          autoClose={3000}
          position="top-right"
        />
      </div>
    </div>
  );
};

export default RegisterPage;
