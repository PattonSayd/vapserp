import React from "react";
import Button from "@/components/ui/button";
import { RegistrationFooterButtonsProps } from "@/types/api/registration-organization/registration-footer-buttons-types";

const RegistrationFooterButtons = ({
  parentDivClasses,
  parentDivParentClasses,
  backButtonClasses,
  nextButtonClasses,
  backButtonOnClick,
  nextButtonOnClick,
  nextButtonIconRight,
  nextButtonIconLeft,
  backButtonIconRight,
  backButtonIconLeft,
  backButtonText = "Cancel",
  nextButtonText = "Continue",
  nextButtonIsLoading = false,
  nextButtonLoadingText = "Loading...",
}: RegistrationFooterButtonsProps & {
  nextButtonIsLoading?: boolean;
  nextButtonLoadingText?: string;
}) => {
  return (
    <div
      className={`border-t border-[#E6E9F4]  md:px-2 lg:p-0 ${parentDivParentClasses}`}
    >
      <div
        className={`flex gap-3 justify-end lg:max-w-7xl md:max-w-3xl mx-auto py-4 ${parentDivClasses}`}
      >
        <Button
          type="button"
          classes={`!bg-transparent !text-[#0052CC] !border !border-[#0052CC] !text-base hover:!bg-white !w-32 font-bold !rounded-md ${backButtonClasses}`}
          onClick={backButtonOnClick}
        >
          {backButtonIconLeft} {backButtonText} {backButtonIconRight}
        </Button>
        <Button
          type="button"
          onClick={nextButtonOnClick}
          isLoading={nextButtonIsLoading}
          loadingText={nextButtonLoadingText}
          classes={`!text-white !bg-[#0052CC] !w-32 font-bold text-base !rounded-md hover:!shadow-[1px_2px_10px_#003BE252] ${nextButtonClasses}`}
        >
          {nextButtonIconLeft} {nextButtonText} {nextButtonIconRight}
        </Button>
      </div>
    </div>
  );
};

export default RegistrationFooterButtons;