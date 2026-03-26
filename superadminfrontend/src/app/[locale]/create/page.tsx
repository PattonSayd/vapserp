"use client";
import { toast } from "react-toastify";
import { redirect } from "next/navigation";
import { ChevronRight } from "lucide-react";
import ParticlesBg from "@/components/pages/login/particles-bg";
import CreateHeader from "@/components/pages/create/create-header";
import CreateButtons from "@/components/pages/create/create-buttons";
import React, { useCallback, useRef, useState, useMemo } from "react";
import CreateMainPage from "@/components/pages/create/create-main-page";
import { createOrganization } from "@/services/create-organization/create-organization";
import { CreateOrganizationPayload } from "@/types/api/create-organization/create-organization-types";
import { AdminFormHandle, GeneralFormHandle, SettingsFormHandle } from "@/types/component/form-values-type";

const Create = () => {
  const handleCancel = useCallback(() => {
    redirect("/");
  }, []);

  const [isLoading, setIsLoading] = useState(false);
  const generalRef = useRef<GeneralFormHandle>(null);
  const adminRef = useRef<AdminFormHandle>(null);
  const settingsRef = useRef<SettingsFormHandle>(null);
  const chevronIcon = useMemo(() => <ChevronRight size={15} />, []);

  //  Click function
  const handleCreateOrganization = useCallback(async () => {
    if (generalRef.current && adminRef.current && settingsRef.current) {
      setIsLoading(true);

      try {
        const generalValues = generalRef.current.getValues();
        const adminValues = adminRef.current.getValues();
        const settingsValues = settingsRef.current.getValues();

        const payload: CreateOrganizationPayload = {
          companyName: generalValues.companyName,
          taxNumber: generalValues.taxNumber,
          address: generalValues.address,
          sector: generalValues.sector,
          email: generalValues.email,
          phoneNumber: generalValues.phoneNumber,
          adminFullName: adminValues.adminFullName,
          adminPassword: adminValues.adminPassword,
          adminPhoneNumber: adminValues.adminPhoneNumber,
          parameters: {
            defaultCurrencyId: settingsValues.defaultCurrency,
            decimalPlaces: parseInt(settingsValues.decimalPrecision, 10) || 0,
            tax: 0,
            industry: settingsValues.industry,
            costingMethod: settingsValues.costingMethod,
            dateFormat: settingsValues.dateFormat,
            country: "Azerbaijan",
            city: generalValues.city,
            region: generalValues.region,
            address: generalValues.address,
            brandColor: settingsValues.brandColor,
          },
        };

        const result = await createOrganization(payload);

        if (result.success) {
          toast.success("The organization has been successfully established!");
        }
      } catch {
        toast.error("An error occurred when creating an organization");
      } finally {
        setIsLoading(false);
      }
    } else {
      toast.error("The forms are not ready. Try again");
    }
  }, []);

  return (
    <div className="min-h-screen flex items-center justify-center bg-base-100 relative overflow-hidden py-5">
      <ParticlesBg />
      <div className="flex flex-col gap-10">
        <div className="flex flex-col gap-7">
          <CreateHeader
            h1Element="Create Organization"
            pElement="Set up your company and system parameters for superadmin access"
          />
          <div className="relative z-10 flex flex-col md:flex-row backdrop-blur-xs bg-white/40 rounded-xl shadow-2xl overflow-hidden max-w-4xl w-full border border-white/30 px-10 py-3">
            <CreateMainPage
              generalRef={generalRef}
              adminRef={adminRef}
              settingsRef={settingsRef}
            />
          </div>
        </div>
        <CreateButtons
          parentDivParentClasses="lg:px-2"
          nextButtonIconRight={chevronIcon}
          nextButtonLoadingText="Loading ..."
          backButtonOnClick={handleCancel}
          nextButtonOnClick={handleCreateOrganization}
          nextButtonText="Create Organization"
          nextButtonClasses="!w-[222px] bg-base-500 hover:bg-base-600"
          nextButtonIsLoading={isLoading}
        />
      </div>
    </div>
  );
};

export default React.memo(Create);
