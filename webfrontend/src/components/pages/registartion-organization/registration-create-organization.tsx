import { FormikProps } from "formik";
import React, { useCallback, useState } from "react";
import { redirect } from "next/navigation";
import { ChevronRight } from "lucide-react";
import OrganizationForm from "./organization-form";
import OrganizationHeader from "./organization-header";
import { useOrganizationData } from "@/store/register/organization-data";
import RegistrationFooterButtons from "../registartion-organization/registration-footer-buttons";
import { BaseStepProps, CreateNewOrganizationPayload } from "@/types/api/register/register-types";
import { createOrganizationAndGetData } from "@/services/create-organization/create-organization";

const RegistrationCreateOrganization = ({ onNext }: BaseStepProps) => {
  const { setData } = useOrganizationData((state) => state);
  const formRef = React.useRef<FormikProps<CreateNewOrganizationPayload>>(null);
  const [isLoading, setIsLoading] = useState(false);

  const handleSubmit = useCallback(
    async (values: CreateNewOrganizationPayload) => {
      setIsLoading(true);
      try {
        const result = await createOrganizationAndGetData(values);
        if (result.success && result.data) {
          const { id } = result.data;

          setData({
            id,
            // name,
            companyName: values.companyName,
            taxNumber: values.taxNumber,
            phoneNumber: values.phoneNumber,
            sector: values.sector,
            adminPassword: values.adminPassword,
            adminFullName: values.adminFullName,
            email: values.email,
            adminPhoneNumber: values.adminPhoneNumber,
            address: values.address,
          });
          onNext();
        }
      } finally {
        setIsLoading(false);
      }
    }, [onNext, setData]
  );

  const handleCancel = useCallback(() => {
    redirect("/");
  }, []);

  const handleNextClick = useCallback(() => {
    if (formRef.current) {
      formRef.current.submitForm();
    }
  }, []);

  return (
    <div className="min-h-screen flex flex-col lg:gap-2x md:gap-2">
      <div className="flex-1 flex flex-col justify-center">
        <div className="mx-auto flex flex-col gap-15">
          <OrganizationHeader />
          <OrganizationForm ref={formRef} onSubmit={handleSubmit} />
        </div>
      </div>
      <RegistrationFooterButtons
        nextButtonOnClick={handleNextClick}
        backButtonOnClick={handleCancel}
        parentDivParentClasses="lg:px-2"
        nextButtonIconRight={<ChevronRight size={15} />}
        nextButtonIsLoading={isLoading}
        nextButtonLoadingText="Loading ..."
      />
    </div>
  );
};

export default RegistrationCreateOrganization;
